// Informations légales de l'éditeur (page /mentions-legales).
// Un champ vide s'affiche « [À compléter] ».
// Le dépôt GitHub est public : le nom, l'adresse, le SIRET et le téléphone ne sont JAMAIS écrits ici.
// Ils viennent des variables d'environnement Vercel (lues côté serveur, sans NEXT_PUBLIC_).
// Après un changement dans Vercel, il faut redéployer pour que la page les prenne.
const env = (nom: string) => process.env[nom]?.trim() || null;

export function editeur() {
  return {
    nom: env("MENTIONS_NOM"), // nom et prénom de l'entrepreneur individuel
    statut: "Entrepreneur individuel (micro-entreprise)",
    adresse: env("MENTIONS_ADRESSE"),
    siret: env("MENTIONS_SIRET"),
    rcs: env("MENTIONS_RCS"), // ex. « 123 456 789 R.C.S. Ville », affiché seulement s'il est rempli
    telephone: env("MENTIONS_TELEPHONE"),
    email: "contact@yummizy.com",
    directeurPublication: env("MENTIONS_DIRECTEUR_PUBLICATION"), // vide = même nom que l'éditeur
  };
}

export const HEBERGEUR = {
  nom: "Vercel Inc.",
  adresse: "440 N Barranca Ave #4133, Covina, CA 91723, États-Unis",
  site: "https://vercel.com",
};

// Passe à true seulement quand les liens affiliés des drives sont en place :
// affiche la mention « commission » près du bouton drive et la phrase dans Confidentialité.
export const AFFILIATION_ACTIVE = false;
