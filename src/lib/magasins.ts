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

export async function chercherMagasins(lat: number, lon: number, rayonKm: number): Promise<MagasinTrouve[]> {
  const requete = `[out:json][timeout:20];
(
  nwr["shop"="supermarket"](around:${rayonKm * 1000},${lat},${lon});
  nwr["shop"="convenience"]["brand"](around:${rayonKm * 1000},${lat},${lon});
);
out center tags 80;`;
  const reponse = await fetch("https://overpass-api.de/api/interpreter", {
    method: "POST",
    body: new URLSearchParams({ data: requete }),
  });
  if (!reponse.ok) throw new Error(`Overpass ${reponse.status}`);
  const { elements } = (await reponse.json()) as { elements: ElementOsm[] };

  return elements
    .map((e): MagasinTrouve | null => {
      const t = e.tags ?? {};
      const position = e.center ?? (e.lat != null && e.lon != null ? { lat: e.lat, lon: e.lon } : null);
      if (!position) return null;
      const enseigne = t.brand ?? null;
      const nom = t.name ?? enseigne ?? "Supermarché";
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

export type Commune = { libelle: string; code_postal: string; lat: number; lon: number };

// Recherche d'une ville ou d'un code postal (Base Adresse Nationale, IGN).
export async function chercherCommunes(texte: string): Promise<Commune[]> {
  const url = new URL("https://data.geopf.fr/geocodage/search/");
  url.searchParams.set("q", texte);
  url.searchParams.set("type", "municipality");
  url.searchParams.set("limit", "5");
  const reponse = await fetch(url);
  if (!reponse.ok) throw new Error(`Géocodage ${reponse.status}`);
  const { features } = (await reponse.json()) as {
    features: { geometry: { coordinates: [number, number] }; properties: { city?: string; name?: string; postcode?: string; context?: string } }[];
  };
  return features.map((f) => ({
    libelle: `${f.properties.city ?? f.properties.name ?? ""}${f.properties.postcode ? ` (${f.properties.postcode})` : ""}`,
    code_postal: f.properties.postcode ?? "",
    lat: f.geometry.coordinates[1],
    lon: f.geometry.coordinates[0],
  }));
}

// Code postal d'un point, pour le garder dans le profil à la place de la position exacte.
export async function codePostalDe(lat: number, lon: number): Promise<string | null> {
  const url = new URL("https://data.geopf.fr/geocodage/reverse");
  url.searchParams.set("lat", String(lat));
  url.searchParams.set("lon", String(lon));
  url.searchParams.set("limit", "1");
  try {
    const reponse = await fetch(url);
    if (!reponse.ok) return null;
    const { features } = (await reponse.json()) as { features: { properties: { postcode?: string } }[] };
    return features[0]?.properties.postcode ?? null;
  } catch {
    return null;
  }
}
