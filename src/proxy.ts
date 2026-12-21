import type { NextRequest } from "next/server";
import { rafraichirSession } from "@/lib/supabase/proxy";

export async function proxy(request: NextRequest) {
  return rafraichirSession(request);
}

export const config = {
  // Ignore les fichiers statiques et les images.
  matcher: ["/((?!_next/static|_next/image|favicon.ico|sw\\.js|hors-ligne\\.html|manifest\\.webmanifest|.*\\.(?:svg|png|jpg|jpeg|gif|webp)$).*)"],
};
