import type { MetadataRoute } from "next";
import { URL_SITE } from "@/lib/appli";
import { tousLesCreateurs, tousLesSlugs } from "@/lib/recettes";

// Fait à la demande (recettes gardées 5 minutes en mémoire) : une nouvelle recette
// y apparaît toute seule, sans remettre le site en ligne.
export const dynamic = "force-dynamic";

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const [slugs, createurs] = await Promise.all([tousLesSlugs(), tousLesCreateurs()]);
  return [
    "/",
    "/createurs",
    "/aide",
    ...slugs.map((slug) => `/recettes/${encodeURIComponent(slug)}`),
    ...createurs.map((c) => `/createurs/${encodeURIComponent(c.pseudo)}`),
  ].map((chemin) => ({ url: `${URL_SITE}${chemin}` }));
}
