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
const ALCOOL =
  /\b(vin|vins|biere|rhum|cognac|calvados|porto|marsala|kirsch|liqueur|whisky|vodka|cidre|mirin|sake|amaretto|cointreau|grand marnier|gin|tequila|pastis|ouzo|martini|vermouth|limoncello|champagne|prosecco|madere|xeres|armagnac|brandy|alcool)\b/;
// Halal : animaux interdits en plus du porc.
const ANIMAUX_NON_HALAL = /\b(grenouilles?|escargots?|sanglier)\b/;

const estPorc = (nom: string) => PORC.test(normaliser(nom)) && !SAUF.test(normaliser(nom));

// Casher : animaux interdits en plus du porc et des fruits de mer, et vin non certifié.
const ANIMAUX_NON_CASHER =
  /\b(lapin|cheval|grenouilles?|escargots?|anguilles?|silure|requin|esturgeon|lotte|calamars?|encornets?|poulpe|seiche|caviar|autruche|gibier|sanglier)\b/;
const VIN = /\b(vin|porto|cognac|armagnac|brandy|marsala|champagne|madere|xeres|muscat)\b/;
const VIANDE =
  /\b(boeuf|veau|agneau|mouton|poulet|poulets|dinde|canard|volaille|viande|viandes|steak|steaks|hache|merguez|kefta|kofta|escalopes?|pilons?|hauts de cuisse|foie gras|magret|confit|gesiers?|bouillon de (poulet|boeuf|volaille|veau)|fond de (veau|volaille)|cotes? d'agneau|gigot|entrecote|bavette|rumsteck|faux-filet|osso)\b/;
const VEGETAL = /\b(vegetale?s?|vegan|soja|sans viande)\b/;

const estViande = (nom: string) => VIANDE.test(normaliser(nom)) && !VEGETAL.test(normaliser(nom));
const estLaitier = (nom: string) => allergenesDe(nom).includes("lait");
const estPoisson = (nom: string) => allergenesDe(nom).includes("poissons");

export function ingredientInterdit(nom: string, regime: Restriction): boolean {
  const n = normaliser(nom);
  if (regime === "halal") {
    return estPorc(nom) || ANIMAUX_NON_HALAL.test(n) || (ALCOOL.test(n) && !/\b(vinaigre|sans alcool)\b/.test(n));
  }
  if (regime === "casher") {
    const a = allergenesDe(nom);
    return (
      estPorc(nom) ||
      a.includes("crustaces") ||
      a.includes("mollusques") ||
      ANIMAUX_NON_CASHER.test(n) ||
      (VIN.test(n) && !/\b(vinaigre|casher|kasher)\b/.test(n))
    );
  }
  return false;
}

// Casher : jamais de viande avec du lait (ni avec du poisson), même si chaque ingrédient est permis.
function melangeInterdit(ingredients: IngredientRecette[], regime: Restriction): boolean {
  if (regime !== "casher" || !ingredients.some((i) => estViande(i.nom))) return false;
  return ingredients.some((i) => estLaitier(i.nom) || estPoisson(i.nom));
}

// Remplacements automatiques pour une recette casher avec de la viande : beurre, crème et lait
// passent en version végétale. Le fromage, lui, ne se remplace pas : la recette sera cachée.
const PARVE: { mot: RegExp; par: string }[] = [
  { mot: /^beurre\b/, par: "Margarine végétale" },
  { mot: /^creme\b/, par: "Crème végétale (soja ou avoine)" },
  { mot: /^lait\b/, par: "Lait végétal (avoine ou soja)" },
];

// Applique les remplacements prévus pour les régimes de la personne.
export function adapterRecette(
  recette: Recette,
  restrictions: Restriction[],
): { recette: Recette; remplacements: Remplacement[] } {
  const utiles = (recette.substitutions ?? []).filter((s) => s.regimes.some((r) => restrictions.includes(r)));
  const remplacements: Remplacement[] = [];
  let ingredients: IngredientRecette[] = recette.ingredients.map((i) => {
    const s = utiles.find((u) => normaliser(u.remplace) === normaliser(i.nom));
    if (!s) return i;
    remplacements.push({ remplace: i.nom, par: s.par });
    return { ...i, nom: s.par };
  });
  if (restrictions.includes("casher") && ingredients.some((i) => estViande(i.nom))) {
    ingredients = ingredients.map((i) => {
      const p = estLaitier(i.nom) ? PARVE.find((x) => x.mot.test(normaliser(i.nom))) : undefined;
      if (!p) return i;
      remplacements.push({ remplace: i.nom, par: p.par });
      return { ...i, nom: p.par };
    });
  }
  if (remplacements.length === 0) return { recette, remplacements: [] };
  return { recette: { ...recette, ingredients }, remplacements };
}

// Une recette dont le titre parle de porc (« Filet mignon de porc… ») n'est pas proposée
// en halal ni en casher, même avec un remplacement : ce serait choquant.
const titreAvecPorc = (titre: string) => estPorc(titre);

// La recette (déjà adaptée) convient-elle à ces régimes ?
export function compatible(origine: Recette, adaptee: Recette, restrictions: Restriction[]): boolean {
  return restrictions.every((r) => {
    if ((r === "halal" || r === "casher") && titreAvecPorc(origine.titre)) return false;
    const prevue = origine.regimes.includes(r) || (origine.substitutions ?? []).some((s) => s.regimes.includes(r));
    if (!prevue) return false;
    return !adaptee.ingredients.some((i) => ingredientInterdit(i.nom, r)) && !melangeInterdit(adaptee.ingredients, r);
  });
}
