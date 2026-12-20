import { allergenesDe } from "./allergenes";
import type { Restriction } from "./libelles";
import type { IngredientRecette, Recette } from "./recettes";

// Remplacement d'un ingrédient pour certains régimes (ex. speck → dinde fumée pour halal et casher).
export type Substitution = { remplace: string; par: string; regimes: Restriction[] };
export type Remplacement = { remplace: string; par: string };

const normaliser = (t: string) =>
  t.normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/œ/gi, "oe").toLowerCase();

// Filet de sécurité : ce qui n'est jamais halal ni casher, même si la recette est mal classée.
const PORC =
  /\b(porc|cochon|lard|lardons?|jambon|bacon|chorizo|saucisses?|saucisson|speck|mortadelle|pancetta|guanciale|rillettes?|chipolatas?|andouille|andouillette|boudin|coppa|prosciutto|serrano|lardo|nduja|saindoux|gelatine)\b/;
// « Lardons de volaille », « jambon de dinde », « saucisses végétales »… sont acceptés.
const SAUF = /\b(volaille|dinde|poulet|boeuf|veau|agneau|vegetale?s?|vegan|halal|casher|kasher|poisson)\b/;
const ALCOOL = /\b(vin|biere|rhum|cognac|calvados|porto|marsala|kirsch|liqueur|whisky|vodka|cidre|mirin|sake)\b/;

const estPorc = (nom: string) => PORC.test(normaliser(nom)) && !SAUF.test(normaliser(nom));

export function ingredientInterdit(nom: string, regime: Restriction): boolean {
  const n = normaliser(nom);
  if (regime === "halal") return estPorc(nom) || (ALCOOL.test(n) && !/\bvinaigre\b/.test(n));
  if (regime === "casher") {
    const a = allergenesDe(nom);
    return estPorc(nom) || a.includes("crustaces") || a.includes("mollusques");
  }
  return false;
}

// Applique les remplacements prévus pour les régimes de la personne.
export function adapterRecette(
  recette: Recette,
  restrictions: Restriction[],
): { recette: Recette; remplacements: Remplacement[] } {
  const utiles = (recette.substitutions ?? []).filter((s) => s.regimes.some((r) => restrictions.includes(r)));
  if (utiles.length === 0) return { recette, remplacements: [] };
  const remplacements: Remplacement[] = [];
  const ingredients: IngredientRecette[] = recette.ingredients.map((i) => {
    const s = utiles.find((u) => normaliser(u.remplace) === normaliser(i.nom));
    if (!s) return i;
    remplacements.push({ remplace: i.nom, par: s.par });
    return { ...i, nom: s.par };
  });
  return { recette: { ...recette, ingredients }, remplacements };
}

// La recette (déjà adaptée) convient-elle à ces régimes ?
export function compatible(origine: Recette, adaptee: Recette, restrictions: Restriction[]): boolean {
  return restrictions.every((r) => {
    const prevue = origine.regimes.includes(r) || (origine.substitutions ?? []).some((s) => s.regimes.includes(r));
    if (!prevue) return false;
    return !adaptee.ingredients.some((i) => ingredientInterdit(i.nom, r));
  });
}
