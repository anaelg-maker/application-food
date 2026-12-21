import { tt } from "@/i18n/langues";
import type { ArticlePlacard } from "./placard";
import { soustraire } from "./quantites";
import type { RecetteDeLaSemaine } from "./semaine";

export type ArticleCourses = {
  cle: string;
  nom: string;
  rayon: string;
  quantite: number | null;
  unite: string | null;
  recettes: string[];
  // Ce qu'il y a déjà au placard, quand il en manque encore un peu.
  dejaAuPlacard?: string;
};

export type RayonCourses = { rayon: string; libelle: string; articles: ArticleCourses[] };

// Ordre de passage dans un magasin classique.
export const RAYONS: [string, string][] = [
  ["fruits_legumes", tt("Fruits et légumes")],
  ["boucherie", tt("Boucherie, poisson")],
  ["frais", tt("Frais")],
  ["epicerie", tt("Épicerie")],
  ["surgeles", tt("Surgelés")],
];

export const ORDRE_RAYONS = RAYONS.map(([r]) => r);
export const LIBELLES_RAYONS: Record<string, string> = Object.fromEntries(RAYONS);

const normaliser = (nom: string) =>
  nom
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .replace(/œ/gi, "oe")
    .toLowerCase()
    .trim();

// Arrondit à une valeur pratique selon l'unité.
function arrondir(quantite: number, unite: string | null) {
  if (!unite || unite === "pièce" || unite === "gousse" || unite === "cube") return Math.ceil(quantite - 0.05);
  if (unite === "g" || unite === "ml") return quantite >= 100 ? Math.ceil(quantite / 10) * 10 : Math.ceil(quantite / 5) * 5;
  return Math.ceil(quantite * 2) / 2;
}

// Additionne les ingrédients de toutes les recettes de la semaine,
// en adaptant les quantités au nombre de portions choisi.
// Les articles déjà au placard sont mis de côté.
export function listeDeCourses(
  semaine: RecetteDeLaSemaine[],
  placard: ArticlePlacard[] = [],
  formater: (quantite: number | null, unite: string | null) => string = formaterQuantite,
): { rayons: RayonCourses[]; auPlacard: ArticleCourses[] } {
  const stock = new Map(placard.map((p) => [normaliser(p.nom), p]));
  const articles = new Map<string, ArticleCourses>();

  for (const { recette, portions } of semaine) {
    const facteur = portions / recette.portions;
    for (const i of recette.ingredients) {
      const cle = `${i.nom.toLowerCase()}|${i.unite ?? ""}`;
      const existant = articles.get(cle);
      const ajout = i.quantite === null ? null : i.quantite * facteur;
      if (existant) {
        existant.quantite =
          existant.quantite === null || ajout === null ? existant.quantite ?? ajout : existant.quantite + ajout;
        if (!existant.recettes.includes(recette.titre)) existant.recettes.push(recette.titre);
      } else {
        articles.set(cle, {
          cle,
          nom: i.nom,
          rayon: i.rayon,
          quantite: ajout,
          unite: i.unite,
          recettes: [recette.titre],
        });
      }
    }
  }

  const arrondis = [...articles.values()].map((a) => ({
    ...a,
    quantite: a.quantite === null ? null : arrondir(a.quantite, a.unite),
  }));
  // Au placard : on n'achète que ce qui manque. Sans quantité connue, on considère qu'il y en a assez.
  const tous: ArticleCourses[] = [];
  const auPlacard: ArticleCourses[] = [];
  for (const a of arrondis) {
    const p = stock.get(normaliser(a.nom));
    if (!p) {
      tous.push(a);
      continue;
    }
    const reste =
      a.quantite === null || p.quantite === null
        ? null
        : soustraire({ quantite: a.quantite, unite: a.unite }, { quantite: p.quantite, unite: p.unite });
    if (reste === null || reste <= 0) auPlacard.push(a);
    else tous.push({ ...a, quantite: arrondir(reste, a.unite), dejaAuPlacard: formater(p.quantite, p.unite) });
  }
  auPlacard.sort((a, b) => a.nom.localeCompare(b.nom, "fr"));

  const connus = new Set(RAYONS.map(([r]) => r));
  const rayons = [...RAYONS, ["autre", tt("Divers")] as [string, string]]
    .map(([rayon, libelle]) => ({
      rayon,
      libelle,
      articles: tous
        .filter((a) => (rayon === "autre" ? !connus.has(a.rayon) : a.rayon === rayon))
        .sort((a, b) => a.nom.localeCompare(b.nom, "fr")),
    }))
    .filter((r) => r.articles.length > 0);
  return { rayons, auPlacard };
}

// t : traduit l'unité (c. à soupe → tbsp…), au pluriel quand il le faut (« 2 gousses »).
export function formaterQuantite(
  quantite: number | null,
  unite: string | null,
  t: (texte: string) => string = (texte) => texte,
  locale = "fr-FR",
) {
  if (quantite === null) return unite ? t(unite) : "";
  const nombre = quantite.toLocaleString(locale);
  if (!unite || unite === "pièce") return nombre;
  const pluriel = quantite > 1 && ["gousse", "pincée", "poignée", "cube"].includes(unite);
  return `${nombre} ${t(pluriel ? `${unite}s` : unite)}`;
}
