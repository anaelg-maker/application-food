// Langues de l'appli. Pour en ajouter une : l'ajouter ici, puis lancer
// `npm run traduire` (traduction automatique par l'IA, voir scripts/traduire.mjs).

export const LANGUES = {
  fr: { nom: "Français", locale: "fr-FR" },
  en: { nom: "English", locale: "en-GB" },
  es: { nom: "Español", locale: "es-ES" },
  de: { nom: "Deutsch", locale: "de-DE" },
  it: { nom: "Italiano", locale: "it-IT" },
  pt: { nom: "Português", locale: "pt-PT" },
} as const;

export type Langue = keyof typeof LANGUES;

export const LANGUE_PAR_DEFAUT: Langue = "fr";
export const COOKIE_LANGUE = "langue";

export const estLangue = (valeur: unknown): valeur is Langue =>
  typeof valeur === "string" && Object.hasOwn(LANGUES, valeur);

export const localeDe = (langue: Langue) => LANGUES[langue].locale;

// Choisit la langue d'après celle du téléphone ou du navigateur (en-tête Accept-Language).
export function langueDepuisEntete(entete: string | null | undefined): Langue {
  if (!entete) return LANGUE_PAR_DEFAUT;
  const demandes = entete
    .split(",")
    .map((morceau) => {
      const [code, ...options] = morceau.trim().split(";");
      const q = options.find((o) => o.trim().startsWith("q="));
      return { code: code.trim().toLowerCase().slice(0, 2), poids: q ? Number(q.trim().slice(2)) || 0 : 1 };
    })
    .sort((a, b) => b.poids - a.poids);
  return demandes.find((d) => estLangue(d.code))?.code as Langue | undefined ?? LANGUE_PAR_DEFAUT;
}

export type Variables = Record<string, string | number>;
export type Traducteur = (texte: string, variables?: Variables) => string;
export type Messages = Record<string, string>;

// Le texte français sert de clé : t("Mes favoris") renvoie la traduction, ou le
// français si elle manque. Les {variables} sont remplacées après traduction.
export function creerTraducteur(messages: Messages | undefined): Traducteur {
  return (texte, variables) => {
    const traduit = messages?.[texte] || texte;
    if (!variables) return traduit;
    return traduit.replace(/\{(\w+)\}/g, (tout, nom: string) =>
      Object.hasOwn(variables, nom) ? String(variables[nom]) : tout,
    );
  };
}

// Marque un texte à traduire sans le traduire tout de suite (listes de libellés) :
// il sera traduit à l'affichage avec t(...). Le script de traduction repère tt("...").
export const tt = <T extends string>(texte: T): T => texte;
