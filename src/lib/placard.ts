import "server-only";
import { cache } from "react";
import { supabaseEstConfigure } from "./supabase/config";
import { creerClientServeur } from "./supabase/server";

// Pour comparer « Œufs » et « oeufs », « Ail » et « ail »...
export const normaliserNom = (nom: string) =>
  nom
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .replace(/œ/gi, "oe")
    .toLowerCase()
    .trim();

export type ArticlePlacard = { nom: string; quantite: number | null; unite: string | null };

export const monPlacard = cache(async (utilisateurId: string): Promise<ArticlePlacard[]> => {
  if (!supabaseEstConfigure) return [];
  const supabase = await creerClientServeur();
  const { data, error } = await supabase
    .from("placard")
    .select("nom, quantite, unite")
    .eq("utilisateur_id", utilisateurId)
    .order("nom");
  if (error) {
    console.error("Lecture du placard impossible :", error.message);
    return [];
  }
  return data.map((l) => ({
    nom: l.nom as string,
    quantite: l.quantite == null ? null : Number(l.quantite),
    unite: (l.unite as string | null) ?? null,
  }));
});
