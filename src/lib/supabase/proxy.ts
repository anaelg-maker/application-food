import { createServerClient } from "@supabase/ssr";
import { NextResponse, type NextRequest } from "next/server";
import { supabaseEstConfigure, supabaseKey, supabaseUrl } from "./config";

// Rafraîchit la session de connexion à chaque visite pour qu'elle n'expire pas.
export async function rafraichirSession(request: NextRequest) {
  let reponse = NextResponse.next({ request });
  if (!supabaseEstConfigure) return reponse;

  const supabase = createServerClient(supabaseUrl, supabaseKey, {
    cookies: {
      getAll() {
        return request.cookies.getAll();
      },
      setAll(cookiesAEcrire, entetes) {
        for (const { name, value } of cookiesAEcrire) request.cookies.set(name, value);
        reponse = NextResponse.next({ request });
        for (const { name, value, options } of cookiesAEcrire) {
          reponse.cookies.set(name, value, options);
        }
        for (const [cle, valeur] of Object.entries(entetes ?? {})) {
          reponse.headers.set(cle, valeur);
        }
      },
    },
  });

  // Ne rien mettre entre la création du client et cet appel.
  await supabase.auth.getClaims();
  return reponse;
}
