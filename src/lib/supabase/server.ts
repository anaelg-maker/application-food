import "server-only";
import { createServerClient } from "@supabase/ssr";
import { cookies } from "next/headers";
import { supabaseKey, supabaseUrl } from "./config";

// Client Supabase côté serveur (pages, actions). Lit la session dans les cookies.
export async function creerClientServeur() {
  const cookieStore = await cookies();
  return createServerClient(supabaseUrl, supabaseKey, {
    cookies: {
      getAll() {
        return cookieStore.getAll();
      },
      setAll(cookiesAEcrire) {
        try {
          for (const { name, value, options } of cookiesAEcrire) {
            cookieStore.set(name, value, options);
          }
        } catch {
          // Appelé depuis une page : impossible d'écrire, le proxy s'en charge.
        }
      },
    },
  });
}
