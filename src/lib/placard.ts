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

export const monPlacard = cache(async (utilisateurId: string): Promise<string[]> => {
  if (!supabaseEstConfigure) return [];
  const supabase = await creerClientServeur();
  const { data, error } = await supabase
    .from("placard")
    .select("nom")
    .eq("utilisateur_id", utilisateurId)
    .order("nom");
  if (error) {
    console.error("Lecture du placard impossible :", error.message);
    return [];
  }
  return data.map((l) => l.nom);
});
