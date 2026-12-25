// Transforme data/recettes-exemple.json en supabase/seed.sql.
// Lance : npm run seed:generer
// Le seed peut être relancé autant de fois qu'on veut : il met à jour les recettes existantes.
import { readFileSync, writeFileSync } from "node:fs";

const recettes = JSON.parse(
  readFileSync(new URL("../data/recettes-exemple.json", import.meta.url), "utf8"),
);

const texte = (v) => (v == null ? "null" : `'${String(v).replaceAll("'", "''")}'`);
const nombre = (v) => (v == null ? "null" : String(Number(v)));
const tableau = (valeurs) =>
  valeurs.length === 0 ? "'{}'::text[]" : `array[${valeurs.map(texte).join(", ")}]::text[]`;

// Recettes retirées du JSON : on les supprime aussi de la base (leurs entrées de semaine partent avec).
const RECETTES_RETIREES = [
  "pates-ail-huile-piment", "tortilla-de-patatas", "dal-lentilles-corail", "riz-saute-aux-oeufs", "borani-banjan",
  "oyakodon", "shakshuka", "poulet-coco-curry-express", "soupe-de-legumes-maison", "chili-sin-carne",
  // Retirée à la demande de la créatrice (25/12) : ne pas la remettre.
  "curry-brocoli-pois-chiches",
];

const lignes = [
  "-- Fichier généré par scripts/generer-seed.mjs : ne pas modifier à la main.",
  "-- Recettes de l'appli (data/recettes-exemple.json).",
  "",
  `delete from public.recettes where slug in (${RECETTES_RETIREES.map(texte).join(", ")});`,
  "",
];

const ingredients = new Map();
for (const r of recettes) for (const i of r.ingredients) ingredients.set(i.nom, i.rayon);

lignes.push("insert into public.ingredients (nom, rayon) values");
lignes.push(
  [...ingredients].map(([nom, rayon]) => `  (${texte(nom)}, ${texte(rayon)})`).join(",\n") +
    "\non conflict (nom) do update set rayon = excluded.rayon;",
  "",
);

for (const r of recettes) {
  lignes.push(
    `insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source, credit_source_url, image_url, image_credit, image_source_url, type_repas, kcal_par_portion, proteines_g, glucides_g, lipides_g, macros_estimees, substitutions)`,
    `values (${texte(r.slug)}, ${texte(r.titre)}, ${texte(r.description)}, ${texte(r.origine)}, ${texte(r.difficulte)}, ${nombre(r.temps_preparation_min)}, ${nombre(r.temps_cuisson_min)}, ${nombre(r.portions)}, ${nombre(r.cout_par_portion_euros)}, ${tableau(r.regimes)}, ${tableau(r.etapes)}, ${texte(r.credit_source ?? null)}, ${texte(r.credit_source_url ?? null)}, ${texte(r.image_url ?? null)}, ${texte(r.image_credit ?? null)}, ${texte(r.image_source_url ?? null)}, ${texte(r.type_repas ?? "plat")}, ${nombre(r.kcal_par_portion)}, ${nombre(r.proteines_g)}, ${nombre(r.glucides_g)}, ${nombre(r.lipides_g)}, ${r.macros_estimees === false ? "false" : "true"}, ${texte(JSON.stringify(r.substitutions ?? []))}::jsonb)`,
    "on conflict (slug) do update set titre = excluded.titre, description = excluded.description, origine = excluded.origine, difficulte = excluded.difficulte, temps_preparation_min = excluded.temps_preparation_min, temps_cuisson_min = excluded.temps_cuisson_min, portions = excluded.portions, cout_par_portion_euros = excluded.cout_par_portion_euros, regimes = excluded.regimes, etapes = excluded.etapes, credit_source = excluded.credit_source, credit_source_url = excluded.credit_source_url, image_url = excluded.image_url, image_credit = excluded.image_credit, image_source_url = excluded.image_source_url, type_repas = excluded.type_repas, kcal_par_portion = excluded.kcal_par_portion, proteines_g = excluded.proteines_g, glucides_g = excluded.glucides_g, lipides_g = excluded.lipides_g, macros_estimees = excluded.macros_estimees, substitutions = excluded.substitutions;",
    "",
    // On repart de zéro pour les ingrédients de la recette, pour suivre le JSON.
    `delete from public.recette_ingredients where recette_id = (select id from public.recettes where slug = ${texte(r.slug)});`,
  );
  r.ingredients.forEach((i, ordre) => {
    lignes.push(
      `insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)`,
      `select r.id, i.id, ${nombre(i.quantite)}, ${texte(i.unite)}, ${texte(i.precision ?? null)}, ${ordre}`,
      `from public.recettes r, public.ingredients i where r.slug = ${texte(r.slug)} and i.nom = ${texte(i.nom)}`,
      "on conflict (recette_id, ingredient_id) do update set quantite = excluded.quantite, unite = excluded.unite, precision = excluded.precision, ordre = excluded.ordre;",
    );
  });
  lignes.push("");
}

writeFileSync(new URL("../supabase/seed.sql", import.meta.url), lignes.join("\n"));
console.log(`seed.sql généré : ${recettes.length} recettes, ${ingredients.size} ingrédients.`);
