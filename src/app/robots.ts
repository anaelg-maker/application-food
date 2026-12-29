import type { MetadataRoute } from "next";
import { URL_SITE } from "@/lib/appli";

// Ce que les moteurs de recherche peuvent visiter. Les pages personnelles n'ont
// rien à montrer sans compte : on les laisse de côté.
export default function robots(): MetadataRoute.Robots {
  return {
    rules: {
      userAgent: "*",
      allow: "/",
      disallow: ["/api/", "/auth/", "/compte", "/profil", "/semaine", "/courses", "/placard", "/mes-recettes", "/notifications"],
    },
    sitemap: `${URL_SITE}/sitemap.xml`,
  };
}
