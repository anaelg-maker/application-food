import Link from "next/link";
import { emailEnAttente, renvoyerEmailActivation } from "@/app/compte/actions";
import { Formulaire } from "@/components/formulaire";
import { titreTraduit, traducteur } from "@/i18n/serveur";

export const generateMetadata = titreTraduit("Active ton compte");

// Juste après l'inscription : une vraie page pour dire d'aller ouvrir l'e-mail d'activation.
export default async function PageEmailEnvoye() {
  const [email, t] = await Promise.all([emailEnAttente(), traducteur()]);
  return (
    <div className="mx-auto flex max-w-sm flex-col gap-6 py-4">
      <div className="flex flex-col items-center gap-3 text-center">
        <p className="flex size-24 items-center justify-center rounded-full bg-soleil/40 text-5xl" aria-hidden>
          📬
        </p>
        <h1 className="font-titre text-3xl leading-tight font-extrabold">{t("Plus qu'une étape : active ton compte")}</h1>
        <p className="text-gris">
          {email
            ? t("On vient d'envoyer un e-mail à {email}.", { email })
            : t("On vient de t'envoyer un e-mail.")}
        </p>
      </div>

      <ol className="flex flex-col gap-3 rounded-carte border border-trait bg-carte p-5">
        {[
          t("Ouvre ta boîte mail (Gmail, Outlook, Hotmail…)."),
          t("Ouvre l'e-mail « Active ton compte Yummizy »."),
          t("Appuie sur le bouton « Activer mon compte ». C'est tout !"),
        ].map((etape, i) => (
          <li key={i} className="flex items-start gap-3">
            <span className="flex size-8 shrink-0 items-center justify-center rounded-full bg-sauge font-bold text-white">{i + 1}</span>
            <span className="pt-1">{etape}</span>
          </li>
        ))}
      </ol>

      <p className="rounded-xl bg-soleil/30 px-4 py-3 text-sm">
        <strong>{t("Tu ne le vois pas ?")}</strong>{" "}
        {t("Regarde dans tes spams (courrier indésirable) : il y arrive parfois. Il peut aussi mettre une ou deux minutes.")}
      </p>

      {email && (
        <section className="flex flex-col gap-2">
          <h2 className="text-sm font-medium">{t("Toujours rien ?")}</h2>
          <Formulaire action={renvoyerEmailActivation} boutonTexte="Renvoyer l'e-mail">
            {null}
          </Formulaire>
        </section>
      )}

      <p className="text-center text-sm text-gris">
        {t("Mauvaise adresse ?")}{" "}
        <Link href="/inscription" className="font-medium text-sauge underline underline-offset-4">
          {t("Recommencer l'inscription")}
        </Link>
        <br />
        {t("Déjà activé ?")}{" "}
        <Link href="/connexion" className="font-medium text-sauge underline underline-offset-4">
          {t("Se connecter")}
        </Link>
      </p>
    </div>
  );
}
