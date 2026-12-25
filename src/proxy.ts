import type { NextRequest } from "next/server";
import { COOKIE_PUB, compterArrivee, estUnRobot, etiquetteValide } from "@/lib/pubs";
import { rafraichirSession } from "@/lib/supabase/proxy";

export async function proxy(request: NextRequest) {
  const reponse = await rafraichirSession(request);

  // Arrivée depuis une pub (?de=…) : on la compte une fois, et l'étiquette suit le visiteur
  // jusqu'à son inscription dans un cookie de session (effacé à la fermeture du navigateur).
  const etiquette = etiquetteValide(request.nextUrl.searchParams.get("de"));
  if (etiquette && request.method === "GET" && !estUnRobot(request.headers.get("user-agent"))) {
    if (request.cookies.get(COOKIE_PUB)?.value !== etiquette) {
      await compterArrivee(etiquette);
      reponse.cookies.set(COOKIE_PUB, etiquette, { httpOnly: true, sameSite: "lax", secure: true, path: "/" });
    }
  }
  return reponse;
}

export const config = {
  // Ignore les fichiers statiques et les images.
  matcher: ["/((?!_next/static|_next/image|favicon.ico|sw\\.js|hors-ligne\\.html|manifest\\.webmanifest|.*\\.(?:svg|png|jpg|jpeg|gif|webp)$).*)"],
};
