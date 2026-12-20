import type { RecetteDeLaSemaine } from "./semaine";

export type ArticleCourses = {
  cle: string;
  nom: string;
  rayon: string;
  quantite: number | null;
  unite: string | null;
  recettes: string[];
};

export type RayonCourses = { rayon: string; libelle: string; articles: ArticleCourses[] };

// Ordre de passage dans un magasin classique.
export const RAYONS: [string, string][] = [
  ["fruits_legumes", "Fruits et légumes"],
  ["boucherie", "Boucherie, poisson"],
  ["frais", "Frais"],
  ["epicerie", "Épicerie"],
  ["surgeles", "Surgelés"],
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
  placard: string[] = [],
): { rayons: RayonCourses[]; auPlacard: ArticleCourses[] } {
  const dansLePlacard = new Set(placard.map(normaliser));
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
  const tous = arrondis.filter((a) => !dansLePlacard.has(normaliser(a.nom)));
  const auPlacard = arrondis
    .filter((a) => dansLePlacard.has(normaliser(a.nom)))
    .sort((a, b) => a.nom.localeCompare(b.nom, "fr"));

  const connus = new Set(RAYONS.map(([r]) => r));
  const rayons = [...RAYONS, ["autre", "Divers"] as [string, string]]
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

export function formaterQuantite(quantite: number | null, unite: string | null) {
  if (quantite === null) return unite ?? "";
  const nombre = quantite.toLocaleString("fr-FR");
  if (!unite || unite === "pièce") return nombre;
  const pluriel = quantite > 1 && ["gousse", "pincée", "poignée", "cube"].includes(unite) ? "s" : "";
  return `${nombre} ${unite}${pluriel}`;
}
