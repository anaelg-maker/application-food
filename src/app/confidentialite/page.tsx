import type { Metadata } from "next";
import { NOM_APPLI } from "@/lib/appli";

export const metadata: Metadata = { title: "Confidentialité" };

// Brouillon à faire relire avant l'ouverture au public.
// Les passages entre crochets sont à compléter.
export default function PageConfidentialite() {
  return (
    <article className="mx-auto flex max-w-2xl flex-col gap-6 [&_h2]:font-titre [&_h2]:text-xl [&_h2]:font-extrabold [&_li]:ml-5 [&_li]:list-disc [&_p]:text-encre/90">
      <header>
        <h1 className="font-titre text-3xl font-extrabold">Tes données et ta vie privée</h1>
        <p className="mt-2 text-gris">Dernière mise à jour : 20 décembre 2026</p>
      </header>

      <section className="flex flex-col gap-2">
        <h2>En bref</h2>
        <p>
          {NOM_APPLI} garde le minimum pour te proposer des recettes qui te conviennent. On ne vend pas tes
          données, on ne les montre à personne, et tu peux tout effacer en deux clics depuis ton profil.
        </p>
      </section>

      <section className="flex flex-col gap-2">
        <h2>Ce qu&apos;on garde, et pourquoi</h2>
        <ul className="flex flex-col gap-1.5">
          <li>
            <strong>Ton e-mail et ton mot de passe</strong> (chiffré) : pour ton compte.
          </li>
          <li>
            <strong>Ton prénom, ton budget et le nombre de personnes</strong> : pour adapter les recettes et,
            bientôt, les courses.
          </li>
          <li>
            <strong>Ton régime</strong> (végétarien, halal, sans gluten…) : seulement si tu donnes ton accord
            avec la case prévue. Certains régimes peuvent révéler une conviction religieuse ou un problème de
            santé : ce sont des données sensibles, protégées par la loi. On ne s&apos;en sert que pour filtrer tes
            recettes.
          </li>
          <li>
            <strong>Tes allergies et intolérances</strong> : seulement si tu donnes ton accord avec la case prévue,
            car ce sont des données de santé. On ne s&apos;en sert que pour écarter les recettes qui en contiennent.
          </li>
          <li>
            <strong>Tes goûts</strong> (aliments évités, cuisines préférées) : pour trier tes recettes.
          </li>
          <li>
            <strong>Ton objectif</strong> (prise de masse, sèche / healthy) : pour trier les recettes.
          </li>
          <li>
            <strong>Ton magasin et ton code postal</strong> : pour préparer tes courses dans le magasin que tu as
            choisi. Ta position exacte n&apos;est jamais enregistrée : elle sert seulement, sur ton appareil, à
            trouver les magasins proches (données OpenStreetMap et Base Adresse Nationale).
          </li>
          <li>
            <strong>Tes favoris, les recettes que tu as faites et tes notes</strong> : pour retrouver tes recettes
            et calculer la note moyenne. Les autres voient seulement la moyenne, jamais qui a noté quoi.
          </li>
          <li>
            <strong>Les recettes que tu ajoutes</strong> (lien ou photo) : le contenu est envoyé à notre fournisseur
            d&apos;IA (Anthropic) pour être mis au format, puis gardé dans ton compte, visible par toi seul.
          </li>
          <li>
            <strong>Le code de notifications de ton téléphone</strong>, seulement si tu actives les rappels dans
            l&apos;appli : pour t&apos;envoyer un rappel par semaine, via Google (Android) ou Apple (iPhone). Le bouton
            « Arrêter les rappels » l&apos;efface.
          </li>
        </ul>
      </section>

      <section className="flex flex-col gap-2">
        <h2>Qui peut les voir</h2>
        <p>
          Toi seul. La base de données empêche les autres utilisateurs de lire ton profil. Tes données ne sont
          jamais envoyées à des publicitaires ni à des outils de statistiques.
        </p>
      </section>

      <section className="flex flex-col gap-2">
        <h2>Où elles sont stockées</h2>
        <p>Chez notre hébergeur de base de données, Supabase, sur des serveurs situés dans l&apos;Union européenne.</p>
      </section>

      <section className="flex flex-col gap-2">
        <h2>Combien de temps</h2>
        <p>
          Tant que ton compte existe. Si tu le supprimes, tout est effacé immédiatement. [À compléter : durée
          de conservation des comptes inactifs, par exemple 3 ans.]
        </p>
      </section>

      <section className="flex flex-col gap-2">
        <h2>Tes droits</h2>
        <ul className="flex flex-col gap-1.5">
          <li>Retirer ton accord pour le régime ou les allergies : décoche la case dans ton profil, ils sont effacés.</li>
          <li>Modifier tes informations : depuis ton profil.</li>
          <li>Supprimer ton compte et toutes tes données : en bas de ton profil.</li>
          <li>
            Pour toute autre demande (copie de tes données, question) : [À compléter : adresse e-mail de
            contact]. Tu peux aussi saisir la CNIL (cnil.fr).
          </li>
        </ul>
      </section>

      <section className="flex flex-col gap-2">
        <h2>Responsable</h2>
        <p>[À compléter : nom ou société responsable de l&apos;application, et adresse de contact.]</p>
      </section>
    </article>
  );
}
