// Recherche de magasins autour d'un point, avec les données ouvertes d'OpenStreetMap.
// Appelé depuis le navigateur : la position de la personne n'est jamais envoyée à notre serveur.

export type MagasinTrouve = {
  osm_id: string;
  nom: string;
  enseigne: string | null;
  adresse: string | null;
  lat: number;
  lon: number;
  distance_km: number;
};

type ElementOsm = {
  type: string;
  id: number;
  lat?: number;
  lon?: number;
  center?: { lat: number; lon: number };
  tags?: Record<string, string>;
};

// Distance à vol d'oiseau, en km.
export function distanceKm(lat1: number, lon1: number, lat2: number, lon2: number) {
  const rad = (d: number) => (d * Math.PI) / 180;
  const a =
    Math.sin(rad(lat2 - lat1) / 2) ** 2 +
    Math.cos(rad(lat1)) * Math.cos(rad(lat2)) * Math.sin(rad(lon2 - lon1) / 2) ** 2;
  return 6371 * 2 * Math.asin(Math.sqrt(a));
}

// Serveurs Overpass publics : le principal est souvent saturé, on essaie les suivants.
const SERVEURS_OVERPASS = [
  "https://overpass-api.de/api/interpreter",
  "https://overpass.private.coffee/api/interpreter",
  "https://maps.mail.ru/osm/tools/overpass/api/interpreter",
];

async function demander(serveur: string, requete: string, signal: AbortSignal): Promise<{ elements: ElementOsm[] }> {
  const reponse = await fetch(serveur, { method: "POST", body: new URLSearchParams({ data: requete }), signal });
  if (!reponse.ok) throw new Error(`Overpass ${reponse.status}`);
  const donnees = (await reponse.json()) as { elements?: ElementOsm[] };
  if (!Array.isArray(donnees.elements)) throw new Error("Overpass : réponse inattendue");
  return { elements: donnees.elements };
}

// On interroge deux serveurs en même temps et on garde le plus rapide ; le troisième en secours.
async function interrogerOverpass(requete: string): Promise<{ elements: ElementOsm[] }> {
  const arret = new AbortController();
  const minuteur = setTimeout(() => arret.abort(), 12000);
  try {
    return await Promise.any(SERVEURS_OVERPASS.slice(0, 2).map((s) => demander(s, requete, arret.signal)));
  } catch {
    const secours = new AbortController();
    setTimeout(() => secours.abort(), 15000);
    return demander(SERVEURS_OVERPASS[2], requete, secours.signal);
  } finally {
    clearTimeout(minuteur);
    arret.abort(); // coupe la requête la plus lente
  }
}

function versMagasins(elements: ElementOsm[], lat: number, lon: number, nomParDefaut: string): MagasinTrouve[] {
  return elements
    .map((e): MagasinTrouve | null => {
      const t = e.tags ?? {};
      const position = e.center ?? (e.lat != null && e.lon != null ? { lat: e.lat, lon: e.lon } : null);
      if (!position) return null;
      const enseigne = t.brand ?? null;
      const nom = t.name ?? enseigne ?? nomParDefaut;
      const rue = [t["addr:housenumber"], t["addr:street"]].filter(Boolean).join(" ");
      const ville = [t["addr:postcode"], t["addr:city"]].filter(Boolean).join(" ");
      return {
        osm_id: `${e.type}/${e.id}`,
        nom,
        enseigne,
        adresse: [rue, ville].filter(Boolean).join(", ") || null,
        lat: position.lat,
        lon: position.lon,
        distance_km: distanceKm(lat, lon, position.lat, position.lon),
      };
    })
    .filter((m): m is MagasinTrouve => m !== null)
    .sort((a, b) => a.distance_km - b.distance_km);
}

// Boucheries halal ou casher (étiquette OpenStreetMap ou nom qui le dit).
export async function chercherBoucheries(
  lat: number,
  lon: number,
  rayonKm: number,
  regime: "halal" | "casher",
): Promise<MagasinTrouve[]> {
  const autour = `(around:${rayonKm * 1000},${lat},${lon})`;
  const [diete, motif] = regime === "halal" ? ["diet:halal", "halal"] : ["diet:kosher", "cash|kash|cach|kosher"];
  const requete = `[out:json][timeout:12];
(
  nwr["shop"="butcher"]["${diete}"~"yes|only"]${autour};
  nwr["shop"="butcher"]["name"~"${motif}",i]${autour};
  nwr["shop"~"supermarket|convenience"]["${diete}"="only"]${autour};
);
out center tags 40;`;
  const { elements } = await interrogerOverpass(requete);
  return versMagasins(elements, lat, lon, regime === "halal" ? "Boucherie halal" : "Boucherie casher");
}

export async function chercherMagasins(lat: number, lon: number, rayonKm: number): Promise<MagasinTrouve[]> {
  const requete = `[out:json][timeout:12];
(
  nwr["shop"="supermarket"](around:${rayonKm * 1000},${lat},${lon});
  nwr["shop"="convenience"]["brand"](around:${rayonKm * 1000},${lat},${lon});
);
out center tags 80;`;
  const { elements } = await interrogerOverpass(requete);
  return versMagasins(elements, lat, lon, "Supermarché");
}

export type Commune = { libelle: string; code_postal: string; lat: number; lon: number };

// Recherche d'une adresse, d'une ville ou d'un code postal (Géoplateforme IGN, sinon Nominatim d'OpenStreetMap).
export async function chercherCommunes(texte: string): Promise<Commune[]> {
  try {
    const url = new URL("https://data.geopf.fr/geocodage/search");
    url.searchParams.set("q", texte);
    url.searchParams.set("index", "address");
    url.searchParams.set("limit", "5");
    const reponse = await fetch(url, { signal: AbortSignal.timeout(8000) });
    if (!reponse.ok) throw new Error(`Géocodage ${reponse.status}`);
    const { features } = (await reponse.json()) as {
      features: { geometry: { coordinates: [number, number] }; properties: { type?: string; label?: string; city?: string; name?: string; postcode?: string } }[];
    };
    return features.map((f) => ({
      libelle:
        f.properties.type === "municipality" || !f.properties.label
          ? `${f.properties.city ?? f.properties.name ?? ""}${f.properties.postcode ? ` (${f.properties.postcode})` : ""}`
          : f.properties.label,
      code_postal: f.properties.postcode ?? "",
      lat: f.geometry.coordinates[1],
      lon: f.geometry.coordinates[0],
    }));
  } catch {
    return chercherCommunesNominatim(texte);
  }
}

async function chercherCommunesNominatim(texte: string): Promise<Commune[]> {
  const url = new URL("https://nominatim.openstreetmap.org/search");
  url.searchParams.set("q", texte);
  url.searchParams.set("countrycodes", "fr");
  url.searchParams.set("format", "jsonv2");
  url.searchParams.set("addressdetails", "1");
  url.searchParams.set("limit", "5");
  url.searchParams.set("accept-language", "fr");
  const reponse = await fetch(url, { signal: AbortSignal.timeout(8000) });
  if (!reponse.ok) throw new Error(`Nominatim ${reponse.status}`);
  const lieux = (await reponse.json()) as {
    lat: string;
    lon: string;
    name?: string;
    address?: { house_number?: string; road?: string; city?: string; town?: string; village?: string; municipality?: string; postcode?: string };
  }[];
  return lieux.map((l) => {
    const a = l.address ?? {};
    const ville = a.city ?? a.town ?? a.village ?? a.municipality ?? l.name ?? "";
    const rue = [a.house_number, a.road].filter(Boolean).join(" ");
    return {
      libelle: [rue, `${ville}${a.postcode ? ` (${a.postcode})` : ""}`].filter(Boolean).join(", "),
      code_postal: a.postcode ?? "",
      lat: Number(l.lat),
      lon: Number(l.lon),
    };
  });
}

// Beaucoup de magasins n'ont pas d'adresse dans OpenStreetMap (Aldi, Biocoop…) : on la retrouve
// à partir de leur position avec la Géoplateforme. Le numéro n'est gardé que si l'adresse trouvée est
// tout près (moins de 60 m), sinon seulement la rue et la ville.
async function adresseDe(lat: number, lon: number): Promise<string | null> {
  const url = new URL("https://data.geopf.fr/geocodage/reverse");
  url.searchParams.set("lat", String(lat));
  url.searchParams.set("lon", String(lon));
  url.searchParams.set("index", "address");
  url.searchParams.set("limit", "1");
  try {
    const reponse = await fetch(url, { signal: AbortSignal.timeout(8000) });
    if (!reponse.ok) return null;
    const { features } = (await reponse.json()) as {
      features: { properties: { housenumber?: string; street?: string; name?: string; postcode?: string; city?: string; distance?: number } }[];
    };
    const a = features[0]?.properties;
    if (!a) return null;
    const rueSeule = a.street ?? (a.housenumber ? null : a.name) ?? null;
    const rue = a.housenumber && (a.distance ?? 999) < 60 ? [a.housenumber, a.street].filter(Boolean).join(" ") : rueSeule;
    const ville = [a.postcode, a.city].filter(Boolean).join(" ");
    return [rue, ville].filter(Boolean).join(", ") || null;
  } catch {
    return null;
  }
}

// Complète les adresses manquantes (ou réduites à la ville), 8 demandes à la fois.
export async function completerAdresses(magasins: MagasinTrouve[]): Promise<Map<string, string>> {
  const aFaire = magasins.filter((m) => !m.adresse || !/\d|rue|avenue|boulevard|place|route|chemin|all[ée]e|quai|cours/i.test(m.adresse));
  const trouvees = new Map<string, string>();
  for (let i = 0; i < aFaire.length; i += 8) {
    const lot = aFaire.slice(i, i + 8);
    const adresses = await Promise.all(lot.map((m) => adresseDe(m.lat, m.lon)));
    lot.forEach((m, k) => adresses[k] && trouvees.set(m.osm_id, adresses[k]!));
  }
  return trouvees;
}

// Code postal d'un point, pour le garder dans le profil à la place de la position exacte.
export async function codePostalDe(lat: number, lon: number): Promise<string | null> {
  const url = new URL("https://data.geopf.fr/geocodage/reverse");
  url.searchParams.set("lat", String(lat));
  url.searchParams.set("lon", String(lon));
  url.searchParams.set("limit", "1");
  try {
    const reponse = await fetch(url, { signal: AbortSignal.timeout(8000) });
    if (!reponse.ok) return null;
    const { features } = (await reponse.json()) as { features: { properties: { postcode?: string } }[] };
    return features[0]?.properties.postcode ?? null;
  } catch {
    return null;
  }
}
