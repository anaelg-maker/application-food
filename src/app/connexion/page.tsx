import type { Metadata } from "next";
import Link from "next/link";
import { connecter } from "@/app/compte/actions";
import { AvertissementSupabase } from "@/components/avertissement-supabase";
import { Champ, Formulaire } from "@/components/formulaire";

export const metadata: Metadata = { title: "Se connecter" };

export default async function PageConnexion({ searchParams }: PageProps<"/connexion">) {
  const { erreur, suite } = await searchParams;
  return (
    <div className="mx-auto flex max-w-sm flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-extrabold">Se connecter</h1>
        <p className="mt-1 text-gris">Content de te revoir.</p>
      </div>
      <AvertissementSupabase />
      {erreur === "lien" && (
        <p role="alert" className="rounded-xl bg-terracotta-clair px-4 py-3 text-sm text-terracotta">
          Ce lien n&apos;a pas pu ouvrir ta session. Ton compte est sans doute déjà activé : essaie de te connecter.
        </p>
      )}
      {typeof suite === "string" && suite.startsWith("/recettes/") && (
        <p className="rounded-xl bg-pousse-clair px-4 py-3 text-sm text-pousse-fonce">
          Connecte-toi pour ajouter cette recette à ta semaine.
        </p>
      )}
      <Formulaire action={connecter} boutonTexte="Se connecter">
        <input type="hidden" name="suite" value={typeof suite === "string" ? suite : "/"} />
        <Champ label="E-mail" name="email" type="email" autoComplete="email" required />
        <Champ label="Mot de passe" name="mot_de_passe" type="password" autoComplete="current-password" required />
      </Formulaire>
      <p className="text-center text-sm text-gris">
        Pas encore de compte ?{" "}
        <Link href="/inscription" className="font-medium text-sauge underline underline-offset-4">
          Créer un compte
        </Link>
      </p>
    </div>
  );
}
