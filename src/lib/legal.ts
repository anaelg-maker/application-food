// Informations légales de l'éditeur (page /mentions-legales).
// Les champs à null s'affichent « [À compléter] » : ils seront remplis avec l'accord d'anaël
// une fois la micro-entreprise créée (SIRET attendu vers le 9 janvier 2027).
export const EDITEUR = {
  nom: null as string | null, // nom et prénom de l'entrepreneur individuel
  statut: "Entrepreneur individuel (micro-entreprise)",
  adresse: null as string | null,
  siret: null as string | null,
  telephone: null as string | null,
  email: "contact@yummizy.com",
  directeurPublication: null as string | null, // en général le même nom que l'éditeur
};

export const HEBERGEUR = {
  nom: "Vercel Inc.",
  adresse: "440 N Barranca Ave #4133, Covina, CA 91723, États-Unis",
  site: "https://vercel.com",
};

// Passe à true seulement quand les liens affiliés des drives sont en place :
// affiche la mention « commission » près du bouton drive et la phrase dans Confidentialité.
export const AFFILIATION_ACTIVE = false;
