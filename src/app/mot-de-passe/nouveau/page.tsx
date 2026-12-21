import Link from "next/link";
import { choisirNouveauMotDePasse } from "@/app/compte/actions";
import { Champ, Formulaire } from "@/components/formulaire";
import { profilConnecte } from "@/lib/profil";
import { titreTraduit, traducteur } from "@/i18n/serveur";

export const dynamic = "force-dynamic";
export const generateMetadata = titreTraduit("Nouveau mot de passe");

// On arrive ici depuis le lien de l'e-mail « Mot de passe oublié » (session ouverte).
export default async function PageNouveauMotDePasse() {
  const [profil, t] = await Promise.all([profilConnecte(), traducteur()]);
  if (!profil) {
    return (
      <div className="mx-auto flex max-w-sm flex-col gap-4 py-8 text-center">
        <h1 className="font-titre text-3xl font-extrabold">{t("Lien expiré")}</h1>
        <p className="text-gris">{t("Ce lien n'est plus valable. Redemande un e-mail, il arrive en une minute.")}</p>
        <Link
          href="/mot-de-passe"
          className="inline-flex min-h-12 items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
        >
          {t("Recevoir un nouveau lien")}
        </Link>
      </div>
    );
  }
  return (
    <div className="mx-auto flex max-w-sm flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-extrabold">{t("Nouveau mot de passe")}</h1>
        <p className="mt-1 text-gris">{t("Choisis un mot de passe d'au moins 8 caractères.")}</p>
      </div>
      <Formulaire action={choisirNouveauMotDePasse} boutonTexte="Enregistrer">
        <Champ label="Nouveau mot de passe" name="mot_de_passe" type="password" autoComplete="new-password" minLength={8} required />
        <Champ label="Confirme le mot de passe" name="confirmation" type="password" autoComplete="new-password" minLength={8} required />
      </Formulaire>
    </div>
  );
}
