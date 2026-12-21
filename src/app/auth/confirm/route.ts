import type { EmailOtpType } from "@supabase/supabase-js";
import { NextResponse, type NextRequest } from "next/server";
import { creerClientServeur } from "@/lib/supabase/server";

// Lien de confirmation (modèle d'e-mail du README). Marche même si le lien
// est ouvert dans un autre navigateur que celui de l'inscription.
export async function GET(request: NextRequest) {
  const { searchParams, origin } = request.nextUrl;
  const tokenHash = searchParams.get("token_hash");
  const type = searchParams.get("type") as EmailOtpType | null;

  if (tokenHash && type) {
    const supabase = await creerClientServeur();
    const { error } = await supabase.auth.verifyOtp({ token_hash: tokenHash, type });
    if (!error) {
      // Lien « Mot de passe oublié » : on va choisir le nouveau mot de passe.
      const destination = type === "recovery" ? "/mot-de-passe/nouveau" : "/profil?bienvenue=1";
      return NextResponse.redirect(`${origin}${destination}`);
    }
  }
  return NextResponse.redirect(`${origin}/connexion?erreur=lien`);
}
