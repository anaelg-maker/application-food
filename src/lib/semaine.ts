import "server-only";
import { cache } from "react";
import { trouverRecettes, type Recette } from "./recettes";
import { supabaseEstConfigure } from "./supabase/config";
import { creerClientServeur } from "./supabase/server";

export type RecetteDeLaSemaine = { recette: Recette; portions: number };

// Le lundi de la semaine en cours, à l'heure de Paris, au format AAAA-MM-JJ.
export function lundiDeLaSemaine(date = new Date()): string {
  const [annee, mois, jour] = date
    .toLocaleDateString("fr-CA", { timeZone: "Europe/Paris" })
    .split("-")
    .map(Number);
  const jourMidi = new Date(Date.UTC(annee, mois - 1, jour, 12));
  const decalage = (jourMidi.getUTCDay() + 6) % 7; // lundi = 0
  jourMidi.setUTCDate(jourMidi.getUTCDate() - decalage);
  return jourMidi.toISOString().slice(0, 10);
}

export const maSemaine = cache(async (utilisateurId: string): Promise<RecetteDeLaSemaine[]> => {
  if (!supabaseEstConfigure) return [];
  const supabase = await creerClientServeur();
  const { data, error } = await supabase
    .from("semaine_recettes")
    .select("recette_slug, portions")
    .eq("utilisateur_id", utilisateurId)
    .eq("semaine", lundiDeLaSemaine())
    .order("ajoute_le");
  if (error) {
    console.error("Lecture de la semaine impossible :", error.message);
    return [];
  }
  const recettes = await trouverRecettes(data.map((l) => l.recette_slug));
  return data.flatMap((l) => {
    const recette = recettes.get(l.recette_slug);
    return recette ? [{ recette, portions: l.portions }] : [];
  });
});

export const coutTotal = (liste: RecetteDeLaSemaine[]) =>
  liste.reduce((somme, { recette, portions }) => somme + recette.cout_par_portion_euros * portions, 0);
