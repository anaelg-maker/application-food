// Libellés affichés à l'écran pour les valeurs stockées en base.

export const REGIMES = {
  vegetarien: "Végétarien",
  vegan: "Vegan",
  halal: "Halal",
  casher: "Casher",
  sans_gluten: "Sans gluten",
  sans_lactose: "Sans lactose",
  prise_de_masse: "Prise de masse",
  leger: "Léger",
} as const;

export type Regime = keyof typeof REGIMES;
export const LISTE_REGIMES = Object.keys(REGIMES) as Regime[];

export const DIFFICULTES = {
  facile: "Facile",
  moyen: "Moyen",
  avance: "Avancé",
} as const;

export type Difficulte = keyof typeof DIFFICULTES;

export const ORIGINES: Record<string, string> = {
  afghane: "Afghane",
  chinoise: "Chinoise",
  espagnole: "Espagnole",
  francaise: "Française",
  indienne: "Indienne",
  italienne: "Italienne",
  japonaise: "Japonaise",
  maghrebine: "Maghrébine",
  mexicaine: "Mexicaine",
  thailandaise: "Thaïlandaise",
};

export const libelleOrigine = (origine: string) =>
  ORIGINES[origine] ?? origine.charAt(0).toUpperCase() + origine.slice(1);

export const formaterPrix = (euros: number) =>
  euros.toLocaleString("fr-FR", { style: "currency", currency: "EUR" });

export const formaterDuree = (minutes: number) =>
  minutes < 60 ? `${minutes} min` : `${Math.floor(minutes / 60)} h ${String(minutes % 60).padStart(2, "0")}`;
