import { besoinsDe, faisabilite, type Equipement } from "./equipement";
import "server-only";
import exemples from "../../data/recettes-exemple.json";
import { allergenesDeLaRecette, contientAliment, type Allergene } from "./allergenes";
import { libelleOrigine, type Difficulte, type Objectif, type Regime, type Restriction, type TypeRepas } from "./libelles";
import { createClient } from "@supabase/supabase-js";
import { unstable_cache } from "next/cache";
import { adapterRecette, compatible, type Substitution } from "./regimes";
import { cache } from "react";
import { supabaseEstConfigure, supabaseKey, supabaseUrl } from "./supabase/config";
import { langueActuelle, traducteur } from "@/i18n/serveur";
import { traduireRecette } from "@/i18n/recettes";
import type { Langue } from "@/i18n/langues";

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
  type_repas: TypeRepas;
  kcal_par_portion?: number | null;
  proteines_g?: number | null;
  glucides_g?: number | null;
  lipides_g?: number | null;
  macros_estimees?: boolean;
  temps_preparation_min: number;
  temps_cuisson_min: number;
  temps_total_min: number;
  portions: number;
  cout_par_portion_euros: number;
  regimes: Regime[];
  etapes: string[];
  // Étapes d'origine en français, quand la recette est affichée dans une autre langue.
  etapes_fr?: string[];
  image_url?: string | null;
  credit_source?: string | null;
  credit_source_url?: string | null;
  image_credit?: string | null;
  image_source_url?: string | null;
  ingredients: IngredientRecette[];
  substitutions?: Substitution[];
};

export type Filtres = {
  recherche?: string;
  typeRepas?: TypeRepas;
  tempsMax?: number;
  tempsMin?: number;
  difficulte?: Difficulte;
  origine?: string;
  prixMax?: number;
  restrictions?: Restriction[];
  objectif?: Objectif | null;
  allergies?: Allergene[];
  alimentsEvites?: string[];
  cuisinesPreferees?: string[];
  equipements?: Equipement[] | null;
};

const recettesExemple: Recette[] = (exemples as Omit<Recette, "temps_total_min" | "type_repas">[]).map((r) => ({
  type_repas: "plat" as TypeRepas,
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
const recettesFrancaises = cache(async (): Promise<Recette[]> => {
  if (!supabaseEstConfigure) return recettesExemple;
  return recettesEnCache();
});

// Langue de la page en cours ; français s'il n'y a pas de visiteur (tâche planifiée).
async function langueOuFrancais(): Promise<Langue> {
  try {
    return await langueActuelle();
  } catch {
    return "fr";
  }
}

// Les recettes dans la langue du visiteur (titre, description, étapes).
const toutesLesRecettes = cache(async (): Promise<Recette[]> => {
  const [recettes, langue] = await Promise.all([recettesFrancaises(), langueOuFrancais()]);
  return langue === "fr" ? recettes : recettes.map((r) => traduireRecette(r, langue));
});

async function lireRecettesDansLaBase(): Promise<Recette[]> {
  // Client sans session : les recettes sont les mêmes pour tout le monde.
  const supabase = createClient(supabaseUrl, supabaseKey, { auth: { persistSession: false } });
  const { data, error } = await supabase
    .from("recettes")
    .select(
      "slug, titre, description, origine, difficulte, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions, temps_preparation_min, temps_cuisson_min, temps_total_min, portions, cout_par_portion_euros, regimes, etapes, image_url, image_credit, image_source_url, credit_source, credit_source_url, recette_ingredients(quantite, unite, precision, ordre, ingredients(nom, rayon))",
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
    proteines_g: r.proteines_g == null ? null : Number(r.proteines_g),
    glucides_g: r.glucides_g == null ? null : Number(r.glucides_g),
    lipides_g: r.lipides_g == null ? null : Number(r.lipides_g),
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
  const [recettes, francaises, t] = await Promise.all([toutesLesRecettes(), recettesFrancaises(), traducteur()]);
  const recherche = filtres.recherche ? sansAccents(filtres.recherche.trim()) : "";
  // On cherche dans la langue du visiteur et en français (les deux marchent).
  const titresFrancais = new Map(francaises.map((r) => [r.slug, r.titre]));

  const restrictions = filtres.restrictions ?? [];
  const francaisesParSlug = new Map(francaises.map((r) => [r.slug, r]));
  return recettes
    .map((origine) => ({ origine, r: adapterRecette(origine, restrictions).recette }))
    .filter(({ origine, r }) => {
    if (recherche) {
      const texte = sansAccents(
        [
          r.titre,
          titresFrancais.get(r.slug) ?? "",
          r.description,
          r.origine,
          t(libelleOrigine(r.origine)),
          ...r.ingredients.flatMap((i) => [i.nom, t(i.nom)]),
        ].join(" "),
      );
      if (!recherche.split(/\s+/).every((mot) => texte.includes(mot))) return false;
    }
    if (filtres.typeRepas && r.type_repas !== filtres.typeRepas) return false;
    if (filtres.tempsMax && r.temps_total_min > filtres.tempsMax) return false;
    if (filtres.tempsMin && r.temps_total_min < filtres.tempsMin) return false;
    if (filtres.difficulte && r.difficulte !== filtres.difficulte) return false;
    if (filtres.origine && r.origine !== filtres.origine) return false;
    if (filtres.prixMax && r.cout_par_portion_euros > filtres.prixMax) return false;
    if (!compatible(origine, r, restrictions)) return false;
    if (filtres.equipements) {
      const fr = francaisesParSlug.get(r.slug) ?? r;
      if (!faisabilite(besoinsDe(fr.titre, fr.etapes), filtres.equipements).faisable) return false;
    }
    if (filtres.objectif && !r.regimes.includes(filtres.objectif)) return false;
    if (filtres.allergies?.length) {
      const presents = allergenesDeLaRecette(r.ingredients);
      if (filtres.allergies.some((a) => presents.includes(a))) return false;
    }
    if (
      filtres.alimentsEvites?.some(
        (aliment) =>
          contientAliment(r.ingredients, aliment) ||
          contientAliment(r.ingredients.map((i) => ({ ...i, nom: t(i.nom) })), aliment),
      )
    )
      return false;
    return true;
  })
    .map(({ r }) => r)
    .sort((a, b) => {
    // Les cuisines préférées passent en premier, sans rien cacher.
    const pref = filtres.cuisinesPreferees ?? [];
    return Number(pref.includes(b.origine)) - Number(pref.includes(a.origine));
  });
}

export async function origineDisponibles(): Promise<string[]> {
  const recettes = await toutesLesRecettes();
  return [...new Set(recettes.map((r) => r.origine))].sort();
}

// Adresses de toutes les recettes publiées, pour le plan du site.
export async function tousLesSlugs(): Promise<string[]> {
  return (await recettesFrancaises()).map((r) => r.slug);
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
// nom : le nom en français (celui des recettes) ; libelle : le même dans la langue du visiteur.
export async function tousLesIngredients(): Promise<{ nom: string; libelle: string; rayon: string }[]> {
  const [recettes, t] = await Promise.all([recettesFrancaises(), traducteur()]);
  const parNom = new Map<string, string>();
  for (const r of recettes) for (const i of r.ingredients) parNom.set(i.nom, i.rayon);
  return [...parNom]
    .map(([nom, rayon]) => ({ nom, libelle: t(nom), rayon }))
    .sort((a, b) => a.libelle.localeCompare(b.libelle));
}

// ---------- Créateurs (pages /createurs/<pseudo>, à mettre dans leur bio) ----------
// Pseudo d'adresse : « @Toto.Cuistot » devient « toto.cuistot ». Si le crédit cite
// plusieurs comptes (« @a, inspirée de @b »), on garde le premier.
export const pseudoCreateur = (credit: string) =>
  (credit.match(/@?([\w.]+)/)?.[1] ?? credit.trim()).replace(/\.+$/, "").toLowerCase();

export type Createur = { pseudo: string; nom: string; lien: string | null; nbRecettes: number };

function lienProfil(r: Recette, pseudo: string): string | null {
  try {
    const url = new URL(r.credit_source_url ?? "");
    if (url.hostname.endsWith("tiktok.com")) return `https://www.tiktok.com/@${pseudo}`;
    if (url.hostname.endsWith("instagram.com")) return `https://www.instagram.com/${pseudo}/`;
    if (url.hostname.endsWith("youtube.com")) return `https://www.youtube.com/@${pseudo}`;
    return url.origin;
  } catch {
    return null;
  }
}

export async function tousLesCreateurs(): Promise<Createur[]> {
  const recettes = await toutesLesRecettes();
  const parPseudo = new Map<string, Createur>();
  for (const r of recettes) {
    if (!r.credit_source?.trim()) continue;
    const pseudo = pseudoCreateur(r.credit_source);
    const deja = parPseudo.get(pseudo);
    if (deja) deja.nbRecettes++;
    else parPseudo.set(pseudo, { pseudo, nom: `@${pseudo}`, lien: lienProfil(r, pseudo), nbRecettes: 1 });
  }
  return [...parPseudo.values()].sort((a, b) => b.nbRecettes - a.nbRecettes || a.pseudo.localeCompare(b.pseudo));
}

export async function recettesDuCreateur(pseudo: string): Promise<{ createur: Createur; recettes: Recette[] } | null> {
  const cle = pseudoCreateur(decodeURIComponent(pseudo));
  const [createurs, recettes] = await Promise.all([tousLesCreateurs(), toutesLesRecettes()]);
  const createur = createurs.find((c) => c.pseudo === cle);
  if (!createur) return null;
  return { createur, recettes: recettes.filter((r) => r.credit_source && pseudoCreateur(r.credit_source) === cle) };
}
