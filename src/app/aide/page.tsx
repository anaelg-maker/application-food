import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "Aide",
  description: "Les réponses aux questions fréquentes sur Yummizy, et comment nous écrire.",
};

const QUESTIONS: [string, React.ReactNode][] = [
  [
    "Je n'ai pas reçu l'e-mail d'activation",
    "Regarde dans tes spams ou tes courriers indésirables. Tu peux aussi le redemander depuis la page de connexion : essaie de te connecter, on te proposera de renvoyer l'e-mail.",
  ],
  [
    "J'ai oublié mon mot de passe",
    <>
      Va sur{" "}
      <Link href="/mot-de-passe" className="text-sauge underline underline-offset-4">
        Mot de passe oublié
      </Link>{" "}
      : tu recevras un lien pour en choisir un nouveau.
    </>,
  ],
  [
    "Comment changer mon régime, mes allergies ou mon équipement ?",
    <>
      Dans ton{" "}
      <Link href="/profil" className="text-sauge underline underline-offset-4">
        profil
      </Link>
      . Les recettes s&apos;adaptent tout de suite.
    </>,
  ],
  [
    "Comment supprimer mon compte ?",
    "En bas de ton profil, « Supprimer mon compte ». Tout est effacé immédiatement et pour de bon.",
  ],
  [
    "Est-ce que Yummizy est gratuit ?",
    "Oui. L'appli est gratuite, sans abonnement.",
  ],
];

// En français seulement pour l'instant.
export default function PageAide() {
  return (
    <article lang="fr" className="mx-auto flex max-w-2xl flex-col gap-6">
      <header>
        <h1 className="font-titre text-3xl font-extrabold">Besoin d&apos;aide ?</h1>
        <p className="mt-2 text-gris">Les questions qu&apos;on nous pose le plus souvent.</p>
      </header>
      <div className="flex flex-col gap-3">
        {QUESTIONS.map(([question, reponse]) => (
          <details key={question} className="rounded-carte border border-trait bg-carte p-4">
            <summary className="min-h-11 cursor-pointer content-center font-semibold">{question}</summary>
            <p className="mt-2 text-encre/90">{reponse}</p>
          </details>
        ))}
      </div>
      <section className="flex flex-col gap-2 rounded-carte border border-sauge bg-pousse-clair/50 p-5">
        <h2 className="font-titre text-xl font-extrabold">Nous écrire</h2>
        <p>
          Une question, un bug, une idée ? Écris-nous à{" "}
          <a href="mailto:contact@yummizy.com" className="font-medium text-sauge underline underline-offset-4">
            contact@yummizy.com
          </a>
          . On répond en général sous 48 heures.
        </p>
      </section>
    </article>
  );
}
