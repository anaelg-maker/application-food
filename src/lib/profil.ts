import "server-only";
import { cache } from "react";
import { LISTE_ALLERGENES, type Allergene } from "./allergenes";
import { EQUIPEMENTS, type Equipement } from "./equipement";
import { RESTRICTIONS, type Objectif, type Restriction } from "./libelles";
import { supabaseEstConfigure } from "./supabase/config";
import { creerClientServeur } from "./supabase/server";

export type Profil = {
  id: string;
  email: string;
  prenom: string | null;
  nb_personnes: number;
  budget_hebdo_euros: number | null;
  regimes: Restriction[];
  regimes_consentement_le: string | null;
  objectif: Objectif | null;
  code_postal: string | null;
  magasin: Magasin | null;
  boucherie: { osm_id: string; nom: string; adresse: string | null } | null;
  allergies: Allergene[];
  allergies_consentement_le: string | null;
  aliments_evites: string[];
  cuisines_preferees: string[];
  prefere_bio: boolean;
  // null : pas encore renseigné, toutes les recettes restent visibles.
  equipements: Equipement[] | null;
};

export type Magasin = {
  osm_id: string;
  nom: string;
  enseigne: string | null;
  adresse: string | null;
  lat: number;
  lon: number;
};

// Renvoie le profil de la personne connectée, ou null si personne n'est connecté.
// cache() : lu une seule fois par affichage de page, même si plusieurs morceaux le demandent.
export const profilConnecte = cache(async (): Promise<Profil | null> => {
  if (!supabaseEstConfigure) return null;
  const supabase = await creerClientServeur();

  // getClaims vérifie la session sur place, sans aller-retour vers le serveur d'authentification.
  const { data: auth } = await supabase.auth.getClaims();
  const id = auth?.claims?.sub;
  if (!id) return null;

  const { data, error } = await supabase
    .from("profils")
    .select("id, prenom, nb_personnes, budget_hebdo_euros, regimes, regimes_consentement_le, objectif, code_postal, magasin_osm_id, magasin_nom, magasin_enseigne, magasin_adresse, magasin_lat, magasin_lon, boucherie_osm_id, boucherie_nom, boucherie_adresse, allergies, allergies_consentement_le, aliments_evites, cuisines_preferees, prefere_bio, equipements")
    .eq("id", id)
    .maybeSingle();
  // Pas de ligne : le profil sera créé au premier enregistrement.
  if (error) console.error("Lecture du profil impossible :", error.message);

  return {
    id,
    email: typeof auth.claims.email === "string" ? auth.claims.email : "",
    prenom: data?.prenom ?? null,
    nb_personnes: data?.nb_personnes ?? 1,
    budget_hebdo_euros: data?.budget_hebdo_euros == null ? null : Number(data.budget_hebdo_euros),
    regimes: ((data?.regimes ?? []) as string[]).filter((r): r is Restriction =>
      (RESTRICTIONS as readonly string[]).includes(r),
    ),
    regimes_consentement_le: data?.regimes_consentement_le ?? null,
    objectif: (data?.objectif ?? null) as Objectif | null,
    code_postal: data?.code_postal ?? null,
    allergies: ((data?.allergies ?? []) as string[]).filter((a): a is Allergene =>
      (LISTE_ALLERGENES as string[]).includes(a),
    ),
    allergies_consentement_le: data?.allergies_consentement_le ?? null,
    aliments_evites: (data?.aliments_evites ?? []) as string[],
    cuisines_preferees: (data?.cuisines_preferees ?? []) as string[],
    prefere_bio: Boolean(data?.prefere_bio),
    equipements: data?.equipements
      ? (data.equipements as string[]).filter((e): e is Equipement => (EQUIPEMENTS as readonly string[]).includes(e))
      : null,
    boucherie:
      data?.boucherie_osm_id && data.boucherie_nom
        ? { osm_id: data.boucherie_osm_id, nom: data.boucherie_nom, adresse: data.boucherie_adresse }
        : null,
    magasin:
      data?.magasin_osm_id && data.magasin_nom && data.magasin_lat != null && data.magasin_lon != null
        ? {
            osm_id: data.magasin_osm_id,
            nom: data.magasin_nom,
            enseigne: data.magasin_enseigne,
            adresse: data.magasin_adresse,
            lat: data.magasin_lat,
            lon: data.magasin_lon,
          }
        : null,
  };
});
