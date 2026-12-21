import "server-only";
import de from "../../data/traductions/recettes.de.json";
import en from "../../data/traductions/recettes.en.json";
import es from "../../data/traductions/recettes.es.json";
import it from "../../data/traductions/recettes.it.json";
import pt from "../../data/traductions/recettes.pt.json";
import type { Langue } from "./langues";

type TraductionRecette = { titre: string; description: string; etapes: string[] };

// Titre, description et étapes traduits, rangés par slug (générés par scripts/traduire.mjs).
const TRADUCTIONS: Record<Langue, Record<string, TraductionRecette>> = { fr: {}, en, es, de, it, pt };

// Remplace les textes d'une recette par leur traduction, quand elle existe.
// Les noms d'ingrédients restent en français dans les données (ils servent pour les courses
// et le placard) : ils sont traduits à l'affichage avec t().
// etapes_fr garde les étapes en français : les gestes (« Voir le geste ») y sont repérés.
export function traduireRecette<
  R extends { slug: string; titre: string; description: string; etapes: string[]; etapes_fr?: string[] },
>(recette: R, langue: Langue): R {
  const t = TRADUCTIONS[langue][recette.slug];
  if (!t) return recette;
  return {
    ...recette,
    etapes_fr: recette.etapes,
    titre: t.titre,
    description: t.description || recette.description,
    etapes: t.etapes.length === recette.etapes.length ? t.etapes : recette.etapes,
  };
}
