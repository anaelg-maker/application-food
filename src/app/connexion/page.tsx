import Link from "next/link";
import { connecter } from "@/app/compte/actions";
import { AvertissementSupabase } from "@/components/avertissement-supabase";
import { Champ, Formulaire } from "@/components/formulaire";
import { titreTraduit, traducteur } from "@/i18n/serveur";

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
        <p className="rounded-xl bg-pousse-clair px-4 py-3 text-sm text-pousse-fonce">
          {t("Connecte-toi pour ajouter cette recette à ta semaine.")}
        </p>
      )}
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
