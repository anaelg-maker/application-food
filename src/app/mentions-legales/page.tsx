import type { Metadata } from "next";
import Link from "next/link";
import "server-only";
import { editeur, HEBERGEUR } from "@/lib/legal";

export const metadata: Metadata = {
  title: "Mentions légales",
  description: "Qui édite Yummizy, qui l'héberge et comment nous contacter.",
};

const aCompleter = (valeur: string | null) => valeur ?? "[À compléter]";

// En français seulement : obligation légale française (loi pour la confiance dans l'économie numérique).
export default function PageMentionsLegales() {
  const EDITEUR = editeur();
  return (
    <article
      lang="fr"
      className="mx-auto flex max-w-2xl flex-col gap-6 [&_h2]:font-titre [&_h2]:text-xl [&_h2]:font-extrabold [&_p]:text-encre/90 [&_section]:flex [&_section]:flex-col [&_section]:gap-2"
    >
      <header>
        <h1 className="font-titre text-3xl font-extrabold">Mentions légales</h1>
        <p className="mt-2 text-gris">Dernière mise à jour : 28 décembre 2026</p>
      </header>

      <section>
        <h2>Éditeur du site</h2>
        <p>
          Le site yummizy.com et l&apos;application Yummizy sont édités par {aCompleter(EDITEUR.nom)}, {EDITEUR.statut}.
        </p>
        <p>Adresse : {aCompleter(EDITEUR.adresse)}</p>
        <p>SIRET : {aCompleter(EDITEUR.siret)}</p>
        {EDITEUR.rcs && <p>Immatriculation : {EDITEUR.rcs}</p>}
        <p>Téléphone : {aCompleter(EDITEUR.telephone)}</p>
        <p>
          E-mail :{" "}
          <a href={`mailto:${EDITEUR.email}`} className="text-sauge underline underline-offset-4">
            {EDITEUR.email}
          </a>
        </p>
      </section>

      <section>
        <h2>Directeur de la publication</h2>
        <p>{aCompleter(EDITEUR.directeurPublication ?? EDITEUR.nom)}</p>
      </section>

      <section>
        <h2>Hébergeur</h2>
        <p>
          {HEBERGEUR.nom}, {HEBERGEUR.adresse}.{" "}
          <a href={HEBERGEUR.site} className="text-sauge underline underline-offset-4" rel="noopener">
            vercel.com
          </a>
        </p>
        <p>Les données des comptes sont stockées chez Supabase, sur des serveurs situés dans l&apos;Union européenne (Irlande).</p>
      </section>

      <section>
        <h2>Recettes et images</h2>
        <p>
          Les recettes inspirées de créateurs portent la mention « Inspirée de » avec un lien vers le créateur. Les textes
          sont réécrits par Yummizy. Les images signalées comme telles sont générées par intelligence artificielle.
        </p>
        <p>
          Un créateur qui ne souhaite pas voir sa recette sur Yummizy peut écrire à {EDITEUR.email} : elle est retirée
          rapidement.
        </p>
      </section>

      <section>
        <h2>Données personnelles</h2>
        <p>
          Tout est expliqué sur la page{" "}
          <Link href="/confidentialite" className="text-sauge underline underline-offset-4">
            Confidentialité
          </Link>
          .
        </p>
      </section>
    </article>
  );
}
