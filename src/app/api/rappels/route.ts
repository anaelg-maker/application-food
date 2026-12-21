import { createClient } from "@supabase/supabase-js";
import { envoyerNotification, notificationsConfigurees, type Resultat } from "@/lib/notifications";
import { supabaseUrl } from "@/lib/supabase/config";

// Rappel de la semaine, lancé automatiquement par Vercel (voir « crons » dans vercel.json).
// Vercel envoie CRON_SECRET dans l'en-tête Authorization : personne d'autre ne peut le déclencher.
export const dynamic = "force-dynamic";

const RAPPEL = {
  titre: "C'est le moment de choisir tes recettes 🍅",
  texte: "Choisis tes plats de la semaine : ta liste de courses se prépare toute seule.",
  lien: "/semaine",
};

export async function GET(requete: Request) {
  const secret = process.env.CRON_SECRET;
  if (!secret || requete.headers.get("authorization") !== `Bearer ${secret}`) {
    return Response.json({ erreur: "non autorisé" }, { status: 401 });
  }
  const cleSecrete = process.env.SUPABASE_SECRET_KEY;
  if (!supabaseUrl || !cleSecrete || !notificationsConfigurees()) {
    return Response.json({ envoye: 0, info: "Notifications pas encore configurées (clés manquantes)." });
  }

  // Clé secrète : lit tous les téléphones inscrits (jamais exposée au navigateur).
  const supabase = createClient(supabaseUrl, cleSecrete, { auth: { persistSession: false } });
  const { data: appareils, error } = await supabase.from("appareils_notifications").select("jeton, plateforme");
  if (error) return Response.json({ erreur: error.message }, { status: 500 });

  const bilan: Record<Resultat, number> = { envoye: 0, "jeton-perime": 0, erreur: 0, "non-configure": 0 };
  const perimes: string[] = [];
  // Par paquets de 20 pour rester rapide sans surcharger les services.
  for (let i = 0; i < appareils.length; i += 20) {
    const paquet = appareils.slice(i, i + 20);
    const resultats = await Promise.all(
      paquet.map((a) => envoyerNotification(a.plateforme, a.jeton, RAPPEL).catch((): Resultat => "erreur")),
    );
    resultats.forEach((r, j) => {
      bilan[r]++;
      if (r === "jeton-perime") perimes.push(paquet[j].jeton);
    });
  }
  if (perimes.length) await supabase.from("appareils_notifications").delete().in("jeton", perimes);

  return Response.json(bilan);
}
