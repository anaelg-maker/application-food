import { supabaseEstConfigure, supabaseKey, supabaseUrl } from "./supabase/config";

// Étiquettes des liens de pub (https://www.yummizy.com/?de=insta-etudiants).
// Même liste que la table etiquettes_pub dans Supabase : ajouter une étiquette aux deux endroits.
export const ETIQUETTES_PUB = ["insta-etudiants", "insta-placard", "fb-parents", "fb-placard"] as const;
export const COOKIE_PUB = "yummizy-de";

export const etiquetteValide = (e: string | null | undefined): string | null =>
  e && (ETIQUETTES_PUB as readonly string[]).includes(e) ? e : null;

// Robots d'aperçu (Facebook, Instagram, TikTok…) : ils ouvrent le lien mais ne sont pas des visiteurs.
const ROBOTS = /bot|crawl|spider|facebookexternalhit|facebot|preview|meta-externalagent|slurp|lighthouse|headless/i;
export const estUnRobot = (userAgent: string | null) => !userAgent || ROBOTS.test(userAgent);

// +1 au compteur anonyme du jour pour cette étiquette (rien sur la personne).
export async function compterArrivee(etiquette: string) {
  if (!supabaseEstConfigure) return;
  try {
    await fetch(`${supabaseUrl}/rest/v1/rpc/compter_arrivee`, {
      method: "POST",
      headers: { apikey: supabaseKey, authorization: `Bearer ${supabaseKey}`, "content-type": "application/json" },
      body: JSON.stringify({ e: etiquette }),
      signal: AbortSignal.timeout(2000),
    });
  } catch {
    // Un compteur raté ne doit jamais bloquer la page.
  }
}
