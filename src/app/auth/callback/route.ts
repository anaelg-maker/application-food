import { cookies } from "next/headers";
import { NextResponse, type NextRequest } from "next/server";
import { COOKIE_PUB, etiquetteValide } from "@/lib/pubs";
import { creerClientServeur } from "@/lib/supabase/server";

// Retour après le lien d'un e-mail ou après « Continuer avec Google » : on ouvre la session puis on redirige.
export async function GET(request: NextRequest) {
  const { searchParams, origin } = request.nextUrl;
  const code = searchParams.get("code");
  const suite = searchParams.get("suite") ?? "/";
  // On n'accepte que des chemins internes, pour éviter les redirections piégées.
  let destination = suite.startsWith("/") && !suite.startsWith("//") ? suite : "/";

  if (code) {
    const supabase = await creerClientServeur();
    const { data, error } = await supabase.auth.exchangeCodeForSession(code);
    if (!error) {
      // Compte tout neuf (première connexion avec Google) : parcours de bienvenue, où l'accord
      // pour le régime et les allergies est demandé comme pour une inscription par e-mail.
      const cree = data.user?.created_at ? Date.parse(data.user.created_at) : 0;
      if (Date.now() - cree < 10 * 60 * 1000) {
        destination = "/bienvenue";
        const pot = await cookies();
        const de = etiquetteValide(pot.get(COOKIE_PUB)?.value);
        if (de) {
          await supabase.rpc("noter_provenance", { e: de });
          pot.delete(COOKIE_PUB);
        }
      }
      return NextResponse.redirect(`${origin}${destination}`);
    }
  }
  return NextResponse.redirect(`${origin}/connexion?erreur=lien`);
}
