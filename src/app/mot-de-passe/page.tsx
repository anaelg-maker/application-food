import Link from "next/link";
import { demanderNouveauMotDePasse } from "@/app/compte/actions";
import { Champ, Formulaire } from "@/components/formulaire";
import { titreTraduit, traducteur } from "@/i18n/serveur";

export const generateMetadata = titreTraduit("Mot de passe oublié");

export default async function PageMotDePasseOublie() {
  const t = await traducteur();
  return (
    <div className="mx-auto flex max-w-sm flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-extrabold">{t("Mot de passe oublié")}</h1>
        <p className="mt-1 text-gris">{t("Pas de souci : indique ton e-mail, on t'envoie un lien pour en choisir un nouveau.")}</p>
      </div>
      <Formulaire action={demanderNouveauMotDePasse} boutonTexte="Recevoir le lien">
        <Champ label="E-mail" name="email" type="email" autoComplete="email" required />
      </Formulaire>
      <Link href="/connexion" className="self-center text-sm font-medium text-sauge underline underline-offset-4">
        {t("Retour à la connexion")}
      </Link>
    </div>
  );
}
