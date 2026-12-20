// Transforme data/recettes-exemple.json en supabase/seed.sql.
// Lance : npm run seed:generer
import { readFileSync, writeFileSync } from "node:fs";

const recettes = JSON.parse(
  readFileSync(new URL("../data/recettes-exemple.json", import.meta.url), "utf8"),
);

const texte = (v) => (v == null ? "null" : `'${String(v).replaceAll("'", "''")}'`);
const nombre = (v) => (v == null ? "null" : String(Number(v)));
const tableau = (valeurs) =>
  valeurs.length === 0 ? "'{}'::text[]" : `array[${valeurs.map(texte).join(", ")}]::text[]`;

const lignes = [
  "-- Fichier généré par scripts/generer-seed.mjs : ne pas modifier à la main.",
  "-- Recettes d'exemple, en attendant les vraies recettes.",
  "",
];

const ingredients = new Map();
for (const r of recettes) for (const i of r.ingredients) ingredients.set(i.nom, i.rayon);

lignes.push("insert into public.ingredients (nom, rayon) values");
lignes.push(
  [...ingredients].map(([nom, rayon]) => `  (${texte(nom)}, ${texte(rayon)})`).join(",\n") +
    "\non conflict (nom) do nothing;",
  "",
);

for (const r of recettes) {
  lignes.push(
    `insert into public.recettes (slug, titre, description, origine, difficulte, temps_preparation_min, temps_cuisson_min, portions, cout_par_portion_euros, regimes, etapes, credit_source)`,
    `values (${texte(r.slug)}, ${texte(r.titre)}, ${texte(r.description)}, ${texte(r.origine)}, ${texte(r.difficulte)}, ${nombre(r.temps_preparation_min)}, ${nombre(r.temps_cuisson_min)}, ${nombre(r.portions)}, ${nombre(r.cout_par_portion_euros)}, ${tableau(r.regimes)}, ${tableau(r.etapes)}, ${texte(r.credit_source ?? null)})`,
    "on conflict (slug) do nothing;",
    "",
  );
  r.ingredients.forEach((i, ordre) => {
    lignes.push(
      `insert into public.recette_ingredients (recette_id, ingredient_id, quantite, unite, precision, ordre)`,
      `select r.id, i.id, ${nombre(i.quantite)}, ${texte(i.unite)}, ${texte(i.precision ?? null)}, ${ordre}`,
      `from public.recettes r, public.ingredients i where r.slug = ${texte(r.slug)} and i.nom = ${texte(i.nom)}`,
      "on conflict do nothing;",
    );
  });
  lignes.push("");
}

writeFileSync(new URL("../supabase/seed.sql", import.meta.url), lignes.join("\n"));
console.log(`seed.sql généré : ${recettes.length} recettes, ${ingredients.size} ingrédients.`);
