import { unstable_cache } from "next/cache";
import { supabaseEstConfigure, supabaseKey, supabaseUrl } from "./supabase/config";

// Le bouton « Continuer avec Google » n'apparaît que si Google est activé dans Supabase
// (Authentication > Sign In / Providers). Vérifié toutes les 5 minutes.
export const googleActive = unstable_cache(
  async () => {
    if (!supabaseEstConfigure) return false;
    try {
      const reponse = await fetch(`${supabaseUrl}/auth/v1/settings`, {
        headers: { apikey: supabaseKey },
        signal: AbortSignal.timeout(3000),
      });
      if (!reponse.ok) return false;
      const { external } = (await reponse.json()) as { external?: { google?: boolean } };
      return Boolean(external?.google);
    } catch {
      return false;
    }
  },
  ["google-active"],
  { revalidate: 300 },
);
