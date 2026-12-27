import Link from "next/link";
import { connecter } from "@/app/compte/actions";
import { AvertissementSupabase } from "@/components/avertissement-supabase";
import { Champ, Formulaire } from "@/components/formulaire";
import { titreTraduit, traducteur } from "@/i18n/serveur";
import { BoutonGoogle } from "@/components/bouton-google";

export const generateMetadata = titreTraduit("Se connecter");

export default async function PageConnexion({ searchParams }: PageProps<"/connexion">) {
  const [{ erreur, suite }, t] = await Promise.all([searchParams, traducteur()]);
  return (
    <div className="mx-auto flex max-w-sm flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-extrabold">{t("Se connecter")}</h1>
        <p className="mt-1 text-gris">{t("Content de te revoir.")}</p>
      </div>
      <AvertissementSupabase />
      {erreur === "lien" && (
        <p role="alert" className="rounded-xl bg-terracotta-clair px-4 py-3 text-sm text-terracotta">
          {t("Ce lien n'a pas pu ouvrir ta session. Ton compte est sans doute déjà activé : essaie de te connecter.")}
        </p>
      )}
      {typeof suite === "string" && suite.startsWith("/recettes/") && (
        // Souvent un nouveau visiteur (venu de TikTok ou Facebook) : on lui montre d'abord l'inscription.
        <div className="flex flex-col gap-3 rounded-xl bg-pousse-clair px-4 py-3 text-sm text-pousse-fonce">
          <p>{t("Pour ajouter cette recette à ta semaine, connecte-toi ou crée ton compte gratuit.")}</p>
          <Link
            href="/inscription"
            className="inline-flex min-h-11 items-center justify-center rounded-full bg-sauge px-5 font-semibold text-white hover:bg-sauge-fonce"
          >
            {t("Créer un compte")}
          </Link>
        </div>
      )}
      {erreur === "google" && (
        <p role="alert" className="rounded-xl bg-terracotta-clair px-4 py-3 text-sm text-terracotta">
          {t("La connexion avec Google n'a pas marché. Réessaie, ou connecte-toi avec ton e-mail.")}
        </p>
      )}
      <BoutonGoogle suite={typeof suite === "string" ? suite : "/"} />
      <Formulaire action={connecter} boutonTexte="Se connecter">
        <input type="hidden" name="suite" value={typeof suite === "string" ? suite : "/"} />
        <Champ label="E-mail" name="email" type="email" autoComplete="email" required />
        <Champ label="Mot de passe" name="mot_de_passe" type="password" autoComplete="current-password" required />
      </Formulaire>
      <Link href="/mot-de-passe" className="-mt-2 self-center text-sm font-medium text-sauge underline underline-offset-4">
        {t("Mot de passe oublié ?")}
      </Link>
      <p className="text-center text-sm text-gris">
        {t("Pas encore de compte ?")}{" "}
        <Link href="/inscription" className="font-medium text-sauge underline underline-offset-4">
          {t("Créer un compte")}
        </Link>
      </p>
    </div>
  );
}
