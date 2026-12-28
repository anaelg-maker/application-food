import { NOM_APPLI } from "@/lib/appli";
import { AFFILIATION_ACTIVE } from "@/lib/legal";
import { tt } from "@/i18n/langues";
import { titreTraduit, traducteur } from "@/i18n/serveur";

export const generateMetadata = titreTraduit("Confidentialité");

// Ce qu'on garde : [ce que c'est, pourquoi].
const DONNEES = [
  [tt("Ton e-mail et ton mot de passe"), tt("(chiffré) : pour ton compte.")],
  [tt("Ton prénom, ton budget et le nombre de personnes"), tt(": pour adapter les recettes et, bientôt, les courses.")],
  [
    tt("Ton régime"),
    tt(
      "(végétarien, halal, sans gluten…) : seulement si tu donnes ton accord avec la case prévue. Certains régimes peuvent révéler une conviction religieuse ou un problème de santé : ce sont des données sensibles, protégées par la loi. On ne s'en sert que pour filtrer tes recettes.",
    ),
  ],
  [
    tt("Tes allergies et intolérances"),
    tt(
      ": seulement si tu donnes ton accord avec la case prévue, car ce sont des données de santé. On ne s'en sert que pour écarter les recettes qui en contiennent.",
    ),
  ],
  [tt("Tes goûts"), tt("(aliments évités, cuisines préférées) : pour trier tes recettes.")],
  [tt("Ton objectif"), tt("(prise de masse, sèche / healthy) : pour trier les recettes.")],
  [tt("Ta langue"), tt(": pour t'afficher l'appli et t'envoyer les rappels dans ta langue.")],
  [
    tt("Ton magasin et ton code postal"),
    tt(
      ": pour préparer tes courses dans le magasin que tu as choisi. Ta position exacte n'est jamais enregistrée : elle sert seulement, sur ton appareil, à trouver les magasins proches (données OpenStreetMap et Base Adresse Nationale).",
    ),
  ],
  [
    tt("Tes favoris, les recettes que tu as faites et tes notes"),
    tt(": pour retrouver tes recettes et calculer la note moyenne. Les autres voient seulement la moyenne, jamais qui a noté quoi."),
  ],
  [
    tt("Les recettes que tu ajoutes"),
    tt("(lien ou photo) : le contenu est envoyé à notre fournisseur d'IA (Anthropic) pour être mis au format, puis gardé dans ton compte, visible par toi seul."),
  ],
  [
    tt("Tes dépenses de courses"),
    tt(
      " (montant, date, magasin) : pour suivre ton budget. Si tu prends ton ticket en photo, elle est envoyée à notre fournisseur d'IA (Anthropic) pour lire le total, puis elle n'est pas gardée.",
    ),
  ],
  [
    tt("Le code de notifications de ton téléphone"),
    tt(
      ", seulement si tu actives les rappels dans l'appli : pour t'envoyer un rappel par semaine, via Google (Android) ou Apple (iPhone). Le bouton « Arrêter les rappels » l'efface.",
    ),
  ],
];

// Brouillon à faire relire avant l'ouverture au public.
// Les passages entre crochets sont à compléter.
export default async function PageConfidentialite() {
  const t = await traducteur();
  return (
    <article className="mx-auto flex max-w-2xl flex-col gap-6 [&_h2]:font-titre [&_h2]:text-xl [&_h2]:font-extrabold [&_li]:ml-5 [&_li]:list-disc [&_p]:text-encre/90">
      <header>
        <h1 className="font-titre text-3xl font-extrabold">{t("Tes données et ta vie privée")}</h1>
        <p className="mt-2 text-gris">{t("Dernière mise à jour : 28 décembre 2026")}</p>
      </header>

      <section className="flex flex-col gap-2">
        <h2>{t("En bref")}</h2>
        <p>
          {t(
            "{appli} garde le minimum pour te proposer des recettes qui te conviennent. On ne vend pas tes données, on ne les montre à personne, et tu peux tout effacer en deux clics depuis ton profil.",
            { appli: NOM_APPLI },
          )}
        </p>
      </section>

      <section className="flex flex-col gap-2">
        <h2>{t("Ce qu'on garde, et pourquoi")}</h2>
        <ul className="flex flex-col gap-1.5">
          {DONNEES.map(([quoi, pourquoi]) => (
            <li key={quoi}>
              <strong>{t(quoi)}</strong> {t(pourquoi)}
            </li>
          ))}
        </ul>
      </section>

      <section className="flex flex-col gap-2">
        <h2>{t("Qui peut les voir")}</h2>
        <p>
          {t(
            "Toi seul. La base de données empêche les autres utilisateurs de lire ton profil. Tes données ne sont jamais envoyées à des publicitaires ni à des outils de statistiques.",
          )}
        </p>
      </section>

      <section className="flex flex-col gap-2">
        <h2>{t("Si tu viens d'une de nos pubs")}</h2>
        <p>
          {t(
            "Les liens de nos pubs portent une étiquette (par exemple « fb-parents »). On la garde dans un cookie le temps de ta visite, puis avec ton inscription, pour savoir quelle pub marche. On compte aussi les visites par étiquette et par jour, sans rien savoir de toi. Aucun outil de Meta, de TikTok ou d'un autre publicitaire n'est installé sur le site, et rien ne leur est envoyé.",
          )}
        </p>
      </section>

      {AFFILIATION_ACTIVE && (
        <section className="flex flex-col gap-2">
          <h2>{t("Quand tu commandes sur un drive")}</h2>
          <p>
            {t(
              "Certains boutons « Commander » sont des liens affiliés : si tu passes commande, le magasin peut nous verser une petite commission, sans surcoût pour toi. Le lien indique seulement que tu viens de Yummizy. Ton profil, ton régime, tes allergies et ta liste ne sont jamais transmis au magasin ni au réseau d'affiliation.",
            )}
          </p>
        </section>
      )}

      <section className="flex flex-col gap-2">
        <h2>{t("Où elles sont stockées")}</h2>
        <p>{t("Chez notre hébergeur de base de données, Supabase, sur des serveurs situés dans l'Union européenne.")}</p>
      </section>

      <section className="flex flex-col gap-2">
        <h2>{t("Combien de temps")}</h2>
        <p>
          {t(
            "Tant que ton compte existe. Si tu le supprimes, tout est effacé immédiatement. Si tu ne te connectes pas pendant 3 ans, ton compte et toutes tes données sont supprimés.",
          )}
        </p>
      </section>

      <section className="flex flex-col gap-2">
        <h2>{t("Tes droits")}</h2>
        <ul className="flex flex-col gap-1.5">
          <li>{t("Retirer ton accord pour le régime ou les allergies : décoche la case dans ton profil, ils sont effacés.")}</li>
          <li>{t("Modifier tes informations : depuis ton profil.")}</li>
          <li>{t("Supprimer ton compte et toutes tes données : en bas de ton profil.")}</li>
          <li>
            {t(
              "Pour toute autre demande (copie de tes données, question) : écris-nous à contact@yummizy.com. Tu peux aussi saisir la CNIL (cnil.fr).",
            )}
          </li>
        </ul>
      </section>

      <section className="flex flex-col gap-2">
        <h2>{t("Responsable")}</h2>
        <p>{t("Yummizy est en phase de test. Pour toute question sur tes données : contact@yummizy.com.")}</p>
      </section>
    </article>
  );
}
