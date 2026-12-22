import { tt } from "@/i18n/langues";
// Les 14 allergènes à déclaration obligatoire en Europe (règlement INCO).
export const ALLERGENES = {
  gluten: tt("Gluten"),
  crustaces: tt("Crustacés"),
  oeufs: tt("Œufs"),
  poissons: tt("Poissons"),
  arachides: tt("Arachides (cacahuètes)"),
  soja: tt("Soja"),
  lait: tt("Lait (lactose)"),
  fruits_a_coque: tt("Fruits à coque"),
  celeri: tt("Céleri"),
  moutarde: tt("Moutarde"),
  sesame: tt("Sésame"),
  sulfites: tt("Sulfites"),
  lupin: tt("Lupin"),
  mollusques: tt("Mollusques"),
} as const;

export type Allergene = keyof typeof ALLERGENES;
export const LISTE_ALLERGENES = Object.keys(ALLERGENES) as Allergene[];

const normaliser = (texte: string) =>
  texte
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .replace(/œ/gi, "oe")
    .toLowerCase();

// Mots qui signalent un allergène dans le nom d'un ingrédient, et exceptions.
// Repérage automatique : il aide, mais ne remplace pas la lecture des étiquettes.
const REGLES: Record<Allergene, { mots: string[]; sauf?: string[] }> = {
  gluten: {
    mots: ["pate", "spaghetti", "linguine", "mafaldine", "orecchiette", "farine", "pain", "boulgour", "semoule",
      "nouilles chinoises", "vermicelles", "tortilla", "ble", "avoine", "muesli", "pinsa", "pizza", "sauce soja",
      "sauce huitre", "orge", "seigle", "couscous", "chapelure", "biscuit", "gochujang"],
    sauf: ["pates de lentilles", "vermicelles de riz", "nouilles de riz", "galettes de riz", "concentre", "pate de curry"],
  },
  crustaces: { mots: ["crevette", "crabe", "homard", "langoustine", "ecrevisse", "gambas"] },
  oeufs: { mots: ["oeuf", "mayonnaise"] },
  poissons: {
    mots: ["saumon", "thon", "poisson", "cabillaud", "sardine", "anchois", "maquereau", "colin", "truite", "dashi",
      "bonite", "nuoc mam", "sauce nem"],
  },
  arachides: { mots: ["cacahuete", "arachide"] },
  soja: { mots: ["soja", "tofu", "edamame", "miso", "tempeh"], sauf: ["pousses de soja"] },
  lait: {
    mots: ["lait", "beurre", "creme", "fromage", "yaourt", "skyr", "mozzarella", "burrata", "feta", "parmesan",
      "pecorino", "cheddar", "ricotta", "mascarpone", "whey", "alfredo", "chocolat au lait", "muesli au chocolat"],
    sauf: ["lait de coco", "beurre de cacahuete", "yaourt vegetal", "lait d'amande", "lait d'avoine", "lait de soja",
      "lait vegetal", "creme vegetale", "fromage vegetal", "beurre vegetal"],
  },
  fruits_a_coque: {
    mots: ["noix", "amande", "noisette", "pistache", "cajou", "pecan", "macadamia", "pignon", "pesto"],
    sauf: ["noix de coco", "lait de coco", "noix de muscade", "muscade"],
  },
  celeri: { mots: ["celeri"] },
  moutarde: { mots: ["moutarde"] },
  sesame: { mots: ["sesame", "tahine", "tahini", "houmous"] },
  sulfites: { mots: ["vin blanc", "vin rouge", "vinaigre", "fruits secs", "pruneaux"] },
  lupin: { mots: ["lupin"] },
  mollusques: { mots: ["moule", "calamar", "seiche", "poulpe", "huitre", "coquille saint"] },
};

// Le mot doit commencer un mot du nom : « oeuf » trouve « oeufs » mais pas « boeuf ».
const commenceUnMot = (nom: string, mot: string) =>
  new RegExp(`(^|[^a-z])${mot.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}`).test(nom);

export function allergenesDe(nomIngredient: string): Allergene[] {
  const nom = normaliser(nomIngredient);
  return LISTE_ALLERGENES.filter((a) => {
    const { mots, sauf = [] } = REGLES[a];
    if (sauf.some((s) => commenceUnMot(nom, s))) return false;
    return mots.some((m) => commenceUnMot(nom, m));
  });
}

export function allergenesDeLaRecette(ingredients: { nom: string }[]): Allergene[] {
  const trouves = new Set<Allergene>();
  for (const i of ingredients) for (const a of allergenesDe(i.nom)) trouves.add(a);
  return LISTE_ALLERGENES.filter((a) => trouves.has(a));
}

// Familles d'aliments : « champignons » doit aussi cacher les pleurotes, « fromage » le parmesan…
const FAMILLES: Record<string, string[]> = {
  champignon: ["pleurote", "shiitake", "cepe", "girolle", "morille", "chanterelle", "trompette", "enoki", "portobello", "shimeji"],
  fromage: ["parmesan", "mozzarella", "mozza", "feta", "burrata", "emmental", "comte", "gruyere", "cheddar", "chevre", "ricotta", "mascarpone", "roquefort", "camembert", "brie", "raclette", "reblochon", "halloumi", "paneer", "cottage", "pecorino", "gouda", "mimolette", "boursin", "kiri", "fromage"],
  poisson: ["saumon", "thon", "cabillaud", "colin", "merlu", "sardine", "maquereau", "truite", "dorade", "lieu", "hareng", "anchois", "sole", "eglefin", "haddock", "tilapia", "panga", "poisson"],
  "fruits de mer": ["crevette", "gambas", "moule", "calamar", "encornet", "poulpe", "seiche", "crabe", "homard", "langoustine", "saint-jacques", "huitre", "surimi"],
  piment: ["jalapeno", "harissa", "cayenne", "chipotle", "sriracha", "piment"],
};

export const contientAliment = (ingredients: { nom: string }[], aliment: string) => {
  const cherche = normaliser(aliment).trim();
  if (cherche.length < 2) return false;
  // Singulier ou pluriel : « champignons » trouve aussi « champignon ».
  const racine = cherche.length > 3 ? cherche.replace(/(s|x)$/, "") : cherche;
  const mots = [racine, ...(FAMILLES[racine] ?? FAMILLES[cherche] ?? [])];
  return ingredients.some((i) => mots.some((m) => commenceUnMot(normaliser(i.nom), m)));
};
