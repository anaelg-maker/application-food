import "server-only";
import { cache } from "react";
import { supabaseEstConfigure } from "./supabase/config";
import { creerClientServeur } from "./supabase/server";

export type RecettePerso = {
  id: string;
  titre: string;
  description: string | null;
  origine: string | null;
  difficulte: "facile" | "moyen" | "avance";
  type_repas: string;
  temps_preparation_min: number;
  temps_cuisson_min: number;
  portions: number;
  ingredients: { nom: string; quantite: number | null; unite: string | null; rayon: string }[];
  etapes: string[];
  source_url: string | null;
  credit_source: string | null;
  cree_le: string;
};

export const mesRecettesPerso = cache(async (utilisateurId: string): Promise<RecettePerso[]> => {
  if (!supabaseEstConfigure) return [];
  const supabase = await creerClientServeur();
  const { data, error } = await supabase
    .from("recettes_perso")
    .select("*")
    .eq("utilisateur_id", utilisateurId)
    .order("cree_le", { ascending: false });
  if (error) {
    console.error("Lecture des recettes perso impossible :", error.message);
    return [];
  }
  return data as RecettePerso[];
});
