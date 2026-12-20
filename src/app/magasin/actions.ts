"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { profilConnecte } from "@/lib/profil";
import { creerClientServeur } from "@/lib/supabase/server";

export type MagasinChoisi = {
  osm_id: string;
  nom: string;
  enseigne: string | null;
  adresse: string | null;
  lat: number;
  lon: number;
  code_postal: string | null;
};

export async function choisirMagasin(m: MagasinChoisi): Promise<{ erreur?: string }> {
  const profil = await profilConnecte();
  if (!profil) redirect("/connexion?suite=/magasin");

  if (!/^(node|way|relation)\/\d+$/.test(m.osm_id) || !Number.isFinite(m.lat) || !Number.isFinite(m.lon)) {
    return { erreur: "Ce magasin n'est pas valide." };
  }

  const supabase = await creerClientServeur();
  const { error } = await supabase
    .from("profils")
    .update({
      magasin_osm_id: m.osm_id,
      magasin_nom: m.nom.slice(0, 120),
      magasin_enseigne: m.enseigne?.slice(0, 60) ?? null,
      magasin_adresse: m.adresse?.slice(0, 200) ?? null,
      magasin_lat: m.lat,
      magasin_lon: m.lon,
      ...(m.code_postal && /^[0-9]{5}$/.test(m.code_postal) ? { code_postal: m.code_postal } : {}),
    })
    .eq("id", profil.id);

  if (error) {
    console.error("Choix du magasin impossible :", error.message);
    return { erreur: "Impossible d'enregistrer ce magasin. Réessaie." };
  }
  revalidatePath("/", "layout");
  return {};
}

// Boucherie halal ou casher, pour la viande ; null pour l'enlever.
export async function choisirBoucherie(
  b: { osm_id: string; nom: string; adresse: string | null } | null,
): Promise<{ erreur?: string }> {
  const profil = await profilConnecte();
  if (!profil) redirect("/connexion?suite=/magasin");
  if (b && !/^(node|way|relation)\/\d+$/.test(b.osm_id)) return { erreur: "Cette boucherie n'est pas valide." };

  const supabase = await creerClientServeur();
  const { error } = await supabase
    .from("profils")
    .update({
      boucherie_osm_id: b?.osm_id ?? null,
      boucherie_nom: b?.nom.slice(0, 120) ?? null,
      boucherie_adresse: b?.adresse?.slice(0, 200) ?? null,
    })
    .eq("id", profil.id);
  if (error) {
    console.error("Choix de la boucherie impossible :", error.message);
    return { erreur: "Impossible d'enregistrer cette boucherie. Réessaie." };
  }
  revalidatePath("/", "layout");
  return {};
}
