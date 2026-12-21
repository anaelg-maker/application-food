import type { MetadataRoute } from "next";
import { COULEUR_FOND, DESCRIPTION_APPLI, NOM_APPLI } from "@/lib/appli";

// Permet d'installer le site sur l'écran d'accueil du téléphone, comme une appli.
// Icônes fabriquées par `npm run icones` à partir de marque/logo.svg.
export default function manifest(): MetadataRoute.Manifest {
  return {
    id: "/",
    name: NOM_APPLI,
    short_name: NOM_APPLI,
    description: DESCRIPTION_APPLI,
    lang: "fr",
    start_url: "/",
    scope: "/",
    display: "standalone",
    orientation: "portrait",
    background_color: COULEUR_FOND,
    theme_color: COULEUR_FOND,
    categories: ["food", "lifestyle"],
    icons: [
      { src: "/icones/icone-192.png", sizes: "192x192", type: "image/png", purpose: "any" },
      { src: "/icones/icone-512.png", sizes: "512x512", type: "image/png", purpose: "any" },
      { src: "/icones/icone-masquable-512.png", sizes: "512x512", type: "image/png", purpose: "maskable" },
    ],
  };
}
