import { tt } from "@/i18n/langues";
// Libellés affichés à l'écran pour les valeurs stockées en base.

export const REGIMES = {
  vegetarien: tt("Végétarien"),
  vegan: tt("Vegan"),
  halal: tt("Halal"),
  casher: tt("Casher"),
  sans_gluten: tt("Sans gluten"),
  sans_lactose: tt("Sans lactose"),
  prise_de_masse: tt("Prise de masse"),
  leger: tt("Sèche / healthy"),
} as const;

export type Regime = keyof typeof REGIMES;

// Restrictions : on peut en cumuler plusieurs, la recette doit toutes les respecter.
export const RESTRICTIONS = ["vegetarien", "vegan", "halal", "casher", "sans_gluten", "sans_lactose"] as const;
export type Restriction = (typeof RESTRICTIONS)[number];

// Objectifs : un seul à la fois (prise de masse et sèche sont contradictoires).
export const OBJECTIFS = ["prise_de_masse", "leger"] as const;
export type Objectif = (typeof OBJECTIFS)[number];

export const DIFFICULTES = {
  facile: tt("Facile"),
  moyen: tt("Moyen"),
  avance: tt("Difficile"),
} as const;

export type Difficulte = keyof typeof DIFFICULTES;

export const ORIGINES: Record<string, string> = {
  afghane: tt("Afghane"),
  algerienne: tt("Algérienne"),
  americaine: tt("Américaine"),
  antillaise: tt("Antillaise"),
  britannique: tt("Britannique"),
  chinoise: tt("Chinoise"),
  coreenne: tt("Coréenne"),
  espagnole: tt("Espagnole"),
  francaise: tt("Française"),
  fusion: tt("Fusion"),
  grecque: tt("Grecque"),
  hawaienne: tt("Hawaïenne"),
  indienne: tt("Indienne"),
  indonesienne: tt("Indonésienne"),
  italienne: tt("Italienne"),
  japonaise: tt("Japonaise"),
  libanaise: tt("Libanaise"),
  maghrebine: tt("Maghrébine"),
  marocaine: tt("Marocaine"),
  mediterraneenne: tt("Méditerranéenne"),
  mexicaine: tt("Mexicaine"),
  moyen_orientale: tt("Moyen-Orient"),
  philippine: tt("Philippine"),
  portoricaine: tt("Portoricaine"),
  portugaise: tt("Portugaise"),
  reunionnaise: tt("Réunionnaise"),
  scandinave: tt("Scandinave"),
  senegalaise: tt("Sénégalaise"),
  texmex: tt("Tex-Mex"),
  thailandaise: tt("Thaïlandaise"),
  tunisienne: tt("Tunisienne"),
  turque: tt("Turque"),
  venezuelienne: tt("Vénézuélienne"),
  vietnamienne: tt("Vietnamienne"),
};

export const libelleOrigine = (origine: string) =>
  ORIGINES[origine] ?? origine.charAt(0).toUpperCase() + origine.slice(1);

export const formaterPrix = (euros: number, locale = "fr-FR") =>
  euros.toLocaleString(locale, { style: "currency", currency: "EUR" });

export const formaterDuree = (minutes: number) =>
  minutes < 60 ? `${minutes} min` : `${Math.floor(minutes / 60)} h ${String(minutes % 60).padStart(2, "0")}`;

export const TYPES_REPAS = {
  petit_dejeuner: tt("Petit-déjeuner"),
  plat: tt("Plat"),
  gouter: tt("Goûter"),
  encas: tt("En-cas"),
  dessert: tt("Dessert"),
  boisson: tt("Boisson"),
} as const;

export type TypeRepas = keyof typeof TYPES_REPAS;

// « Cuisine indienne » en français ; ailleurs « Cuisine : Indian » (évite les accords d'adjectif).
export const libelleCuisine = (origine: string, t: (texte: string, v?: Record<string, string>) => string, langue: string) =>
  langue === "fr"
    ? `Cuisine ${libelleOrigine(origine).toLowerCase()}`
    : t("Cuisine : {origine}", { origine: t(libelleOrigine(origine)) });
