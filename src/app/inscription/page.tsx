import Link from "next/link";
import { inscrire } from "@/app/compte/actions";
import { AvertissementSupabase } from "@/components/avertissement-supabase";
import { Champ, Formulaire } from "@/components/formulaire";
import { titreTraduit, traducteur } from "@/i18n/serveur";
import { BoutonGoogle } from "@/components/bouton-google";

export const generateMetadata = titreTraduit("Créer un compte");

export default async function PageInscription() {
  const t = await traducteur();
  return (
    <div className="mx-auto flex max-w-sm flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-extrabold">{t("Créer un compte")}</h1>
        <p className="mt-1 text-gris">{t("Gratuit, en 30 secondes. Tu choisiras ton régime et ton budget juste après.")}</p>
      </div>
      <AvertissementSupabase />
      <BoutonGoogle suite="/bienvenue" />
      <Formulaire action={inscrire} boutonTexte="Créer mon compte">
        <Champ label="Prénom" name="prenom" autoComplete="given-name" required maxLength={60} />
        <Champ label="E-mail" name="email" type="email" autoComplete="email" required />
        <Champ
          label="Mot de passe"
          name="mot_de_passe"
          type="password"
          autoComplete="new-password"
          required
          minLength={8}
          aide="8 caractères minimum."
        />
      </Formulaire>
      <p className="text-center text-xs text-gris">
        {t("Tes données restent privées.")}{" "}
        <Link href="/confidentialite" className="underline underline-offset-4">
          {t("Notre politique de confidentialité")}
        </Link>
      </p>
      <p className="text-center text-sm text-gris">
        {t("Déjà un compte ?")}{" "}
        <Link href="/connexion" className="font-medium text-sauge underline underline-offset-4">
          {t("Se connecter")}
        </Link>
      </p>
    </div>
  );
}
