import type { MetadataRoute } from "next";
import { NOM_APPLI } from "@/lib/appli";

// Fiche de l'appli pour l'ajout à l'écran d'accueil (Android, iPhone).
export default function manifest(): MetadataRoute.Manifest {
  return {
    name: NOM_APPLI,
    short_name: NOM_APPLI,
    description: "Des recettes faciles et pas chères, et les courses qui vont avec.",
    start_url: "/",
    display: "standalone",
    background_color: "#fff5e6",
    theme_color: "#fff5e6",
    lang: "fr",
    icons: [
      { src: "/icones/icone-192.png", sizes: "192x192", type: "image/png" },
      { src: "/icones/icone-512.png", sizes: "512x512", type: "image/png", purpose: "any" },
      { src: "/icones/icone-maskable-512.png", sizes: "512x512", type: "image/png", purpose: "maskable" },
    ],
  };
}
