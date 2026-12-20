// Libellés affichés à l'écran pour les valeurs stockées en base.

export const REGIMES = {
  vegetarien: "Végétarien",
  vegan: "Vegan",
  halal: "Halal",
  casher: "Casher",
  sans_gluten: "Sans gluten",
  sans_lactose: "Sans lactose",
  prise_de_masse: "Prise de masse",
  leger: "Sèche / healthy",
} as const;

export type Regime = keyof typeof REGIMES;

// Restrictions : on peut en cumuler plusieurs, la recette doit toutes les respecter.
export const RESTRICTIONS = ["vegetarien", "vegan", "halal", "casher", "sans_gluten", "sans_lactose"] as const;
export type Restriction = (typeof RESTRICTIONS)[number];

// Objectifs : un seul à la fois (prise de masse et sèche sont contradictoires).
export const OBJECTIFS = ["prise_de_masse", "leger"] as const;
export type Objectif = (typeof OBJECTIFS)[number];

export const DIFFICULTES = {
  facile: "Facile",
  moyen: "Moyen",
  avance: "Difficile",
} as const;

export type Difficulte = keyof typeof DIFFICULTES;

export const ORIGINES: Record<string, string> = {
  afghane: "Afghane",
  algerienne: "Algérienne",
  americaine: "Américaine",
  antillaise: "Antillaise",
  britannique: "Britannique",
  chinoise: "Chinoise",
  coreenne: "Coréenne",
  espagnole: "Espagnole",
  francaise: "Française",
  fusion: "Fusion",
  grecque: "Grecque",
  hawaienne: "Hawaïenne",
  indienne: "Indienne",
  indonesienne: "Indonésienne",
  italienne: "Italienne",
  japonaise: "Japonaise",
  libanaise: "Libanaise",
  maghrebine: "Maghrébine",
  marocaine: "Marocaine",
  mediterraneenne: "Méditerranéenne",
  mexicaine: "Mexicaine",
  moyen_orientale: "Moyen-Orient",
  philippine: "Philippine",
  portugaise: "Portugaise",
  reunionnaise: "Réunionnaise",
  senegalaise: "Sénégalaise",
  texmex: "Tex-Mex",
  thailandaise: "Thaïlandaise",
  tunisienne: "Tunisienne",
  turque: "Turque",
  venezuelienne: "Vénézuélienne",
  vietnamienne: "Vietnamienne",
};

export const libelleOrigine = (origine: string) =>
  ORIGINES[origine] ?? origine.charAt(0).toUpperCase() + origine.slice(1);

export const formaterPrix = (euros: number) =>
  euros.toLocaleString("fr-FR", { style: "currency", currency: "EUR" });

export const formaterDuree = (minutes: number) =>
  minutes < 60 ? `${minutes} min` : `${Math.floor(minutes / 60)} h ${String(minutes % 60).padStart(2, "0")}`;

export const TYPES_REPAS = {
  petit_dejeuner: "Petit-déjeuner",
  plat: "Plat",
  gouter: "Goûter",
  encas: "En-cas",
  dessert: "Dessert",
  boisson: "Boisson",
} as const;

export type TypeRepas = keyof typeof TYPES_REPAS;
