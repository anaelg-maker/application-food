import "server-only";
import exemples from "../../data/recettes-exemple.json";
import type { Difficulte, Objectif, Regime, Restriction } from "./libelles";
import { createClient } from "@supabase/supabase-js";
import { unstable_cache } from "next/cache";
import { cache } from "react";
import { supabaseEstConfigure, supabaseKey, supabaseUrl } from "./supabase/config";

export type IngredientRecette = {
  nom: string;
  rayon: string;
  quantite: number | null;
  unite: string | null;
  precision?: string | null;
};

export type Recette = {
  slug: string;
  titre: string;
  description: string;
  origine: string;
  difficulte: Difficulte;
  temps_preparation_min: number;
  temps_cuisson_min: number;
  temps_total_min: number;
  portions: number;
  cout_par_portion_euros: number;
  regimes: Regime[];
  etapes: string[];
  image_url?: string | null;
  credit_source?: string | null;
  credit_source_url?: string | null;
  image_credit?: string | null;
  image_source_url?: string | null;
  ingredients: IngredientRecette[];
};

export type Filtres = {
  recherche?: string;
  tempsMax?: number;
  difficulte?: Difficulte;
  origine?: string;
  prixMax?: number;
  restrictions?: Restriction[];
  objectif?: Objectif | null;
};

const recettesExemple: Recette[] = (exemples as Omit<Recette, "temps_total_min">[]).map((r) => ({
  ...r,
  temps_total_min: r.temps_preparation_min + r.temps_cuisson_min,
}));

// Les recettes sont publiques : on les garde en mémoire 5 minutes au lieu de
// redemander la base à chaque clic. C'est ce qui rend la navigation rapide.
const recettesEnCache = unstable_cache(lireRecettesDansLaBase, ["recettes"], {
  revalidate: 300,
  tags: ["recettes"],
});

// Récupère toutes les recettes publiées : depuis Supabase si branché,
// sinon depuis le fichier d'exemple.
const toutesLesRecettes = cache(async (): Promise<Recette[]> => {
  if (!supabaseEstConfigure) return recettesExemple;
  return recettesEnCache();
});

async function lireRecettesDansLaBase(): Promise<Recette[]> {
  // Client sans session : les recettes sont les mêmes pour tout le monde.
  const supabase = createClient(supabaseUrl, supabaseKey, { auth: { persistSession: false } });
  const { data, error } = await supabase
    .from("recettes")
    .select(
      "slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, temps_total_min, portions, cout_par_portion_euros, regimes, etapes, image_url, image_credit, image_source_url, credit_source, credit_source_url, recette_ingredients(quantite, unite, precision, ordre, ingredients(nom, rayon))",
    )
    .order("cree_le", { ascending: false });

  if (error) {
    // On lève l'erreur pour ne pas garder une liste vide en mémoire.
    throw new Error(`Lecture des recettes impossible : ${error.message}`);
  }

  type LigneIngredient = {
    quantite: number | null;
    unite: string | null;
    precision: string | null;
    ordre: number;
    ingredients: { nom: string; rayon: string } | null;
  };

  return data.map(({ recette_ingredients, ...r }) => ({
    ...r,
    cout_par_portion_euros: Number(r.cout_par_portion_euros),
    ingredients: ((recette_ingredients ?? []) as unknown as LigneIngredient[])
      .sort((a, b) => a.ordre - b.ordre)
      .map((ri) => ({
        nom: ri.ingredients?.nom ?? "",
        rayon: ri.ingredients?.rayon ?? "epicerie",
        quantite: ri.quantite === null ? null : Number(ri.quantite),
        unite: ri.unite,
        precision: ri.precision,
      })),
  })) as Recette[];
}

const sansAccents = (texte: string) =>
  texte.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();

// Le tri et les filtres se font ici : simple et rapide tant qu'il y a
// quelques centaines de recettes. On passera côté base au-delà.
export async function chercherRecettes(filtres: Filtres): Promise<Recette[]> {
  const recettes = await toutesLesRecettes();
  const recherche = filtres.recherche ? sansAccents(filtres.recherche.trim()) : "";

  return recettes.filter((r) => {
    if (recherche) {
      const texte = sansAccents(
        [r.titre, r.description, r.origine, ...r.ingredients.map((i) => i.nom)].join(" "),
      );
      if (!recherche.split(/\s+/).every((mot) => texte.includes(mot))) return false;
    }
    if (filtres.tempsMax && r.temps_total_min > filtres.tempsMax) return false;
    if (filtres.difficulte && r.difficulte !== filtres.difficulte) return false;
    if (filtres.origine && r.origine !== filtres.origine) return false;
    if (filtres.prixMax && r.cout_par_portion_euros > filtres.prixMax) return false;
    if (filtres.restrictions?.some((regime) => !r.regimes.includes(regime))) return false;
    if (filtres.objectif && !r.regimes.includes(filtres.objectif)) return false;
    return true;
  });
}

export async function origineDisponibles(): Promise<string[]> {
  const recettes = await toutesLesRecettes();
  return [...new Set(recettes.map((r) => r.origine))].sort();
}

export async function trouverRecette(slug: string): Promise<Recette | null> {
  const recettes = await toutesLesRecettes();
  return recettes.find((r) => r.slug === slug) ?? null;
}

export async function trouverRecettes(slugs: string[]): Promise<Map<string, Recette>> {
  const recettes = await toutesLesRecettes();
  return new Map(recettes.filter((r) => slugs.includes(r.slug)).map((r) => [r.slug, r]));
}

// Tous les ingrédients connus, pour proposer des noms quand on remplit son placard.
export async function tousLesIngredients(): Promise<{ nom: string; rayon: string }[]> {
  const recettes = await toutesLesRecettes();
  const parNom = new Map<string, string>();
  for (const r of recettes) for (const i of r.ingredients) parNom.set(i.nom, i.rayon);
  return [...parNom].map(([nom, rayon]) => ({ nom, rayon })).sort((a, b) => a.nom.localeCompare(b.nom, "fr"));
}
