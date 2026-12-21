import "server-only";
import { cookies, headers } from "next/headers";
import { cache } from "react";
import { COOKIE_LANGUE, creerTraducteur, estLangue, langueDepuisEntete, type Langue, type Messages } from "./langues";
import de from "./messages/de.json";
import en from "./messages/en.json";
import es from "./messages/es.json";
import it from "./messages/it.json";
import pt from "./messages/pt.json";

// Le français est la langue d'origine : pas de fichier, le texte est déjà la clé.
const MESSAGES: Record<Langue, Messages> = { fr: {}, en, es, de, it, pt };

export const messagesDe = (langue: Langue) => MESSAGES[langue];

// Langue choisie dans le profil (cookie), sinon celle du téléphone.
export const langueActuelle = cache(async (): Promise<Langue> => {
  const choisie = (await cookies()).get(COOKIE_LANGUE)?.value;
  if (estLangue(choisie)) return choisie;
  return langueDepuisEntete((await headers()).get("accept-language"));
});

export const traducteur = cache(async () => creerTraducteur(MESSAGES[await langueActuelle()]));

// Pour un envoi sans visiteur (notifications) : la langue est donnée.
export const traducteurPour = (langue: Langue) => creerTraducteur(MESSAGES[langue]);

// Titre d'onglet traduit : export const generateMetadata = titreTraduit("Mes courses");
export const titreTraduit = (titre: string) => async () => ({ title: (await traducteur())(titre) });
