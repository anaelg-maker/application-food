// Fabrique toutes les icônes à partir d'un seul fichier : marque/logo.svg.
// Lancer : npm run icones (après avoir remplacé le logo).
import { mkdir, readFile } from "node:fs/promises";
import { fileURLToPath } from "node:url";
import sharp from "sharp";

const FOND = "#fff5e6"; // crème (src/lib/appli.ts)
const FOND_ICONE = FOND; // fond des icônes Android adaptatives : le crème du logo
const logo = await readFile(new URL("../marque/logo.svg", import.meta.url));

const carre = (taille) => sharp(logo, { density: 300 }).resize(taille, taille).png().toBuffer();

// Logo réduit et centré sur un fond (zone de sécurité des icônes « masquables » et du splash).
async function centre(taille, part, fond) {
  const interieur = Math.round(taille * part);
  return sharp({ create: { width: taille, height: taille, channels: 4, background: fond } })
    .composite([{ input: await carre(interieur), gravity: "center" }])
    .png()
    .toBuffer();
}

const ecrire = (buffer, chemin) => sharp(buffer).toFile(fileURLToPath(new URL(`../${chemin}`, import.meta.url)));

await mkdir(new URL("../public/icones/", import.meta.url), { recursive: true });
await mkdir(new URL("../mobile/assets/", import.meta.url), { recursive: true });

// Site (onglet du navigateur, écran d'accueil du téléphone).
await ecrire(await carre(192), "public/icones/icone-192.png");
await ecrire(await carre(512), "public/icones/icone-512.png");
await ecrire(await centre(512, 0.8, FOND), "public/icones/icone-maskable-512.png");
await ecrire(await carre(180), "src/app/apple-icon.png");
// L'icône de l'onglet du navigateur est src/app/icon.svg (même dessin) et src/app/favicon.ico.

// Applis Android / iOS (lues par `npx capacitor-assets generate` dans mobile/).
await ecrire(await carre(1024), "mobile/assets/icon-only.png");
await ecrire(await centre(1024, 0.62, { r: 0, g: 0, b: 0, alpha: 0 }), "mobile/assets/icon-foreground.png");
await ecrire(
  await sharp({ create: { width: 1024, height: 1024, channels: 4, background: FOND_ICONE } }).png().toBuffer(),
  "mobile/assets/icon-background.png",
);
await ecrire(await centre(2732, 0.22, FOND), "mobile/assets/splash.png");
await ecrire(await centre(2732, 0.22, "#2a1f14"), "mobile/assets/splash-dark.png");

console.log("Icônes générées dans public/icones/ et mobile/assets/.");
