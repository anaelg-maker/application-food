// Traduit l'appli dans toutes les langues de src/i18n/langues.ts, avec Gemini (Google AI Studio).
//
//   GEMINI_API_KEY=... npm run traduire          (ne traduit que ce qui manque)
//   npm run traduire -- --verifier               (liste ce qui manque, sans rien traduire)
//   npm run traduire -- --langue=de              (une seule langue)
//
// Ce qui est traduit :
//  1. les textes de l'interface : tout texte écrit t("...") ou tt("...") dans src/ ;
//  2. le vocabulaire des recettes : noms d'ingrédients, unités, précisions ;
//  3. le titre, la description et les étapes de chaque recette (data/recettes-exemple.json).
// Résultats : src/i18n/messages/<langue>.json et data/traductions/recettes.<langue>.json.
// Une traduction déjà faite n'est jamais refaite : on peut la corriger à la main dans ces fichiers.

import { readdir, readFile, writeFile } from "node:fs/promises";
import { join } from "node:path";
import { LANGUES } from "../src/i18n/langues.ts";

const RACINE = new URL("..", import.meta.url).pathname;
const MODELE = process.env.GEMINI_MODELE ?? "gemini-3.5-flash";
const VERIFIER = process.argv.includes("--verifier");
// --langue=en : une seule langue (sinon toutes).
const SEULE = process.argv.find((a) => a.startsWith("--langue="))?.slice(9);
const NOMS_LANGUES = { en: "anglais (britannique)", es: "espagnol", de: "allemand", it: "italien", pt: "portugais", ar: "arabe", tr: "turc", nl: "néerlandais", pl: "polonais" };

// ---------- 1. Textes de l'interface ----------
async function fichiers(dossier) {
  const entrees = await readdir(dossier, { withFileTypes: true });
  const liste = await Promise.all(
    entrees.map((e) => (e.isDirectory() ? fichiers(join(dossier, e.name)) : [join(dossier, e.name)])),
  );
  return liste.flat().filter((f) => /\.(ts|tsx)$/.test(f));
}

async function textesInterface() {
  const textes = new Set();
  for (const f of await fichiers(join(RACINE, "src"))) {
    const code = await readFile(f, "utf8");
    for (const m of code.matchAll(/\b(?:t|tt|titreTraduit)\(\s*"((?:[^"\\]|\\.)+)"/g)) textes.add(JSON.parse(`"${m[1]}"`));
    // Textes passés aux composants qui les traduisent eux-mêmes (Champ, Formulaire, BoutonEnvoi).
    // Erreurs et messages renvoyés par le serveur, traduits à l'affichage.
    for (const m of code.matchAll(/\b(?:erreur|message):\s*"((?:[^"\\]|\\.)+)"/g)) textes.add(JSON.parse(`"${m[1]}"`));
    for (const m of code.matchAll(/\b(?:label|aide|boutonTexte|enCours|placeholder)="([^"{}]+)"/g)) if (m[1] !== "…") textes.add(m[1]);
  }
  return textes;
}

// ---------- 2 et 3. Recettes ----------
const recettes = JSON.parse(await readFile(join(RACINE, "data/recettes-exemple.json"), "utf8"));

function vocabulaireRecettes() {
  const vocab = new Set();
  for (const r of recettes) {
    for (const i of r.ingredients) {
      vocab.add(i.nom);
      if (i.unite) vocab.add(i.unite);
      if (i.precision) vocab.add(i.precision);
    }
    if (r.image_credit) vocab.add(r.image_credit);
    for (const s of r.substitutions ?? []) {
      vocab.add(s.remplace);
      vocab.add(s.par);
    }
  }
  // Pluriels des unités qui s'accordent (« 2 gousses »), voir formaterQuantite.
  for (const u of ["gousse", "pincée", "poignée", "cube"]) vocab.add(`${u}s`);
  return vocab;
}

// ---------- Appel à Gemini ----------
async function gemini(consigne, donnees) {
  const cle = process.env.GEMINI_API_KEY ?? process.env.GOOGLE_API_KEY ?? "proxy";
  for (let essai = 1; essai <= 4; essai++) {
    const reponse = await fetch(
      `https://generativelanguage.googleapis.com/v1beta/models/${MODELE}:generateContent`,
      {
        method: "POST",
        headers: { "Content-Type": "application/json", "x-goog-api-key": cle },
        body: JSON.stringify({
          contents: [{ parts: [{ text: `${consigne}\n\n${JSON.stringify(donnees, null, 1)}` }] }],
          generationConfig: { responseMimeType: "application/json", temperature: 0.2 },
        }),
      },
    );
    if (reponse.ok) {
      const json = await reponse.json();
      const texte = json.candidates?.[0]?.content?.parts?.map((p) => p.text ?? "").join("") ?? "";
      try {
        return JSON.parse(texte);
      } catch {
        console.warn(`  réponse illisible (essai ${essai})`);
      }
    } else {
      console.warn(`  erreur ${reponse.status} (essai ${essai}) : ${(await reponse.text()).slice(0, 200)}`);
    }
    await new Promise((r) => setTimeout(r, 2000 * essai));
  }
  throw new Error("Gemini ne répond pas, réessaie plus tard.");
}

const CONTEXTE =
  "Tu traduis une appli mobile de cuisine (recettes faciles et pas chères, liste de courses, placard). " +
  "Ton chaleureux et simple ; on tutoie l'utilisateur en français : utilise la forme familière naturelle de la langue " +
  "cible (« du » en allemand, « tu » en espagnol, italien et portugais). Garde tels quels les {variables} entre accolades, " +
  "les emojis, les symboles (♥ · « » ↗), les noms de marques, le nom de l'appli Yummizy et le mot SUPPRIMER (en majuscules, à taper pour confirmer). " +
  "Ne traduis pas les plats connus par leur nom d'origine (tiramisu, pad thaï, harira…), sauf s'il existe un nom usuel dans la langue cible.";

async function traduireTextes(textes, langue, nature, etiquette = "textes") {
  const resultat = {};
  const lot = 120;
  for (let i = 0; i < textes.length; i += lot) {
    const morceau = textes.slice(i, i + lot);
    process.stdout.write(`  ${etiquette} ${i + morceau.length}/${textes.length}\r`);
    const reponse = await gemini(
      `${CONTEXTE}\nTraduis en ${NOMS_LANGUES[langue] ?? langue} chaque texte français (${nature}). ` +
        `Réponds uniquement par un objet JSON {"texte français": "traduction"} avec exactement les mêmes clés.`,
      Object.fromEntries(morceau.map((t) => [t, ""])),
    );
    for (const t of morceau) if (typeof reponse[t] === "string" && reponse[t].trim()) resultat[t] = reponse[t];
  }
  if (textes.length) process.stdout.write("\n");
  return resultat;
}

async function traduireRecettes(aFaire, langue) {
  const resultat = {};
  const lot = 8;
  for (let i = 0; i < aFaire.length; i += lot) {
    const morceau = aFaire.slice(i, i + lot);
    process.stdout.write(`  recettes ${i + morceau.length}/${aFaire.length}\r`);
    const reponse = await gemini(
      `${CONTEXTE}\nTraduis en ${NOMS_LANGUES[langue] ?? langue} le titre, la description et chaque étape de ces recettes. ` +
        `Garde les nombres, quantités et durées. Réponds uniquement par un objet JSON avec les mêmes clés (slug) ` +
        `et pour chacune {"titre": "...", "description": "...", "etapes": ["...", ...]} avec autant d'étapes que l'original.`,
      Object.fromEntries(morceau.map((r) => [r.slug, { titre: r.titre, description: r.description, etapes: r.etapes }])),
    );
    for (const r of morceau) {
      const t = reponse[r.slug];
      if (t && typeof t.titre === "string" && Array.isArray(t.etapes) && t.etapes.length === r.etapes.length) {
        resultat[r.slug] = { titre: t.titre, description: t.description ?? "", etapes: t.etapes };
      } else console.warn(`\n  ${r.slug} : traduction incomplète, à refaire`);
    }
  }
  if (aFaire.length) process.stdout.write("\n");
  return resultat;
}

const lireJson = async (chemin) => {
  try {
    return JSON.parse(await readFile(chemin, "utf8"));
  } catch {
    return {};
  }
};
const trier = (objet) => Object.fromEntries(Object.entries(objet).sort(([a], [b]) => a.localeCompare(b, "fr")));

// ---------- Programme ----------
const interfaceTextes = await textesInterface();
const vocab = vocabulaireRecettes();
const toutesCles = new Set([...interfaceTextes, ...vocab]);
console.log(`${interfaceTextes.size} textes d'interface, ${vocab.size} mots de recettes, ${recettes.length} recettes.`);

let manque = 0;
for (const langue of Object.keys(LANGUES)) {
  if (langue === "fr" || (SEULE && langue !== SEULE)) continue;
  const cheminMessages = join(RACINE, `src/i18n/messages/${langue}.json`);
  const cheminRecettes = join(RACINE, `data/traductions/recettes.${langue}.json`);
  const messages = await lireJson(cheminMessages);
  const traductionsRecettes = await lireJson(cheminRecettes);

  // On retire ce qui n'existe plus dans le code.
  for (const cle of Object.keys(messages)) if (!toutesCles.has(cle)) delete messages[cle];
  const slugs = new Set(recettes.map((r) => r.slug));
  for (const slug of Object.keys(traductionsRecettes)) if (!slugs.has(slug)) delete traductionsRecettes[slug];

  const interfaceManquante = [...interfaceTextes].filter((t) => !messages[t]);
  const vocabManquant = [...vocab].filter((t) => !messages[t] && !interfaceTextes.has(t));
  const recettesManquantes = recettes.filter((r) => !traductionsRecettes[r.slug]);
  console.log(`${langue} : ${interfaceManquante.length} textes, ${vocabManquant.length} mots, ${recettesManquantes.length} recettes à traduire`);
  manque += interfaceManquante.length + vocabManquant.length + recettesManquantes.length;
  if (VERIFIER) continue;

  Object.assign(messages, await traduireTextes(interfaceManquante, langue, "textes de l'interface"));
  Object.assign(
    messages,
    await traduireTextes(vocabManquant, langue, "ingrédients, unités de mesure et précisions de recettes, à traduire comme on les écrit dans une liste de courses ; abréviations courtes pour les unités (c. à soupe → tbsp en anglais)", "mots de recettes"),
  );
  await writeFile(cheminMessages, JSON.stringify(trier(messages), null, 1) + "\n");
  Object.assign(traductionsRecettes, await traduireRecettes(recettesManquantes, langue));
  await writeFile(cheminRecettes, JSON.stringify(trier(traductionsRecettes), null, 1) + "\n");
}
if (VERIFIER && manque > 0) process.exitCode = 1;
