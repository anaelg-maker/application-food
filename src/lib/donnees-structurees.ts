import { NOM_APPLI, URL_SITE } from "./appli";
import { formaterQuantite } from "./courses";
import { DIFFICULTES, libelleOrigine, REGIMES, TYPES_REPAS } from "./libelles";
import type { Recette } from "./recettes";

// Fiche de la recette au format schema.org, lue par Google (photo, temps, ingrédients…).
// Seulement ce qui est aussi visible sur la page.
export function donneesStructurees(
  recette: Recette,
  { t, langue, locale, moyenne }: {
    t: (texte: string) => string;
    langue: string;
    locale: string;
    moyenne?: { moyenne: number; nombre: number };
  },
) {
  const url = `${URL_SITE}/recettes/${encodeURIComponent(recette.slug)}`;
  const grammes = (valeur: number | null | undefined) => (valeur == null ? undefined : `${valeur} g`);
  return {
    "@context": "https://schema.org",
    "@type": "Recipe",
    name: recette.titre,
    description: recette.description,
    url,
    mainEntityOfPage: url,
    inLanguage: langue,
    image: recette.image_url ? [new URL(recette.image_url, URL_SITE).href] : undefined,
    author: { "@type": "Organization", name: NOM_APPLI, url: URL_SITE },
    isBasedOn: recette.credit_source_url ?? undefined,
    recipeCategory: t(TYPES_REPAS[recette.type_repas]),
    recipeCuisine: t(libelleOrigine(recette.origine)),
    // Google demande de ne pas y répéter la catégorie ni la cuisine.
    keywords: [DIFFICULTES[recette.difficulte], ...recette.regimes.map((r) => REGIMES[r])].map((mot) => t(mot)).join(", "),
    recipeYield: String(recette.portions),
    prepTime: `PT${recette.temps_preparation_min}M`,
    cookTime: `PT${recette.temps_cuisson_min}M`,
    totalTime: `PT${recette.temps_total_min}M`,
    recipeIngredient: recette.ingredients.map((i) =>
      [formaterQuantite(i.quantite, i.unite, t, locale), t(i.nom)].filter(Boolean).join(" "),
    ),
    recipeInstructions: recette.etapes.map((text, n) => ({ "@type": "HowToStep", text, url: `${url}#etape-${n + 1}` })),
    nutrition:
      recette.kcal_par_portion == null
        ? undefined
        : {
            "@type": "NutritionInformation",
            calories: `${recette.kcal_par_portion} kcal`,
            proteinContent: grammes(recette.proteines_g),
            carbohydrateContent: grammes(recette.glucides_g),
            fatContent: grammes(recette.lipides_g),
          },
    // De vrais avis d'utilisateurs seulement : rien tant que personne n'a noté.
    aggregateRating: moyenne
      ? { "@type": "AggregateRating", ratingValue: Number(moyenne.moyenne.toFixed(1)), ratingCount: moyenne.nombre }
      : undefined,
  };
}

// « < » est remplacé pour qu'un texte ne puisse jamais fermer la balise script.
export const enJsonLd = (donnees: object) => JSON.stringify(donnees).replace(/</g, "\\u003c");
