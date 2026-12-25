import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "Règlement du tirage au sort",
  description: "Un panier de courses de 50 € à gagner dès que Yummizy atteint 100 utilisateurs.",
};

// En français seulement : le jeu est réservé à la France.
export default function PageReglement() {
  return (
    <article
      lang="fr"
      className="mx-auto flex max-w-2xl flex-col gap-6 [&_h2]:font-titre [&_h2]:text-xl [&_h2]:font-extrabold [&_li]:ml-5 [&_li]:list-disc [&_p]:text-encre/90 [&_section]:flex [&_section]:flex-col [&_section]:gap-2"
    >
      <header>
        <h1 className="font-titre text-3xl font-extrabold">Règlement du tirage au sort</h1>
        <p className="mt-2 text-gris">Version du 25 décembre 2026</p>
      </header>

      <section>
        <h2>En bref</h2>
        <p>
          Dès que Yummizy atteint 100 utilisateurs, un participant tiré au sort gagne une carte cadeau de 50 € pour faire
          ses courses dans le magasin de son choix. C&apos;est gratuit, sans aucun achat.
        </p>
      </section>

      <section>
        <h2>Qui organise</h2>
        <p>Le site yummizy.com, créé par un étudiant et en phase de test. Contact : contact@yummizy.com.</p>
      </section>

      <section>
        <h2>Qui peut participer</h2>
        <ul>
          <li>Toute personne de 18 ans ou plus qui habite en France.</li>
          <li>Il faut un compte Yummizy gratuit, encore ouvert au moment du tirage. Un seul compte par personne.</li>
          <li>Les comptes créés avant le jeu participent aussi.</li>
          <li>L&apos;organisateur, sa famille proche et les comptes de test ne participent pas.</li>
        </ul>
      </section>

      <section>
        <h2>Tes chances</h2>
        <ul>
          <li>Ton compte Yummizy : 1 chance.</li>
          <li>Tu es abonné à Yummizy sur TikTok ou Instagram : 1 chance de plus.</li>
          <li>Tu identifies 2 amis en commentaire de la vidéo du jeu, sur TikTok ou Instagram : 1 chance de plus.</li>
        </ul>
        <p>
          Soit 3 chances au maximum par personne. Pour qu&apos;on compte tes chances en plus, envoie ton pseudo TikTok ou
          Instagram à contact@yummizy.com, depuis l&apos;adresse e-mail de ton compte Yummizy, avant le tirage. Identifie
          seulement des amis que ça peut intéresser. Ces chances en plus n&apos;existent pas sur Facebook.
        </p>
      </section>

      <section>
        <h2>Quand a lieu le tirage</h2>
        <p>
          Le jeu commence le 25 décembre 2026. Il n&apos;a pas de date de fin fixée : il se termine quand Yummizy atteint
          100 comptes, hors comptes de test. On l&apos;annonce alors sur TikTok et Instagram, et le tirage a lieu au hasard
          dans les 7 jours qui suivent l&apos;annonce.
        </p>
      </section>

      <section>
        <h2>Ce que tu gagnes</h2>
        <p>
          Une carte cadeau de 50 € du magasin choisi par le gagnant. Si ce magasin n&apos;en propose pas, le gagnant en
          choisit un autre. Le lot n&apos;est pas échangeable contre de l&apos;argent.
        </p>
      </section>

      <section>
        <h2>Comment le gagnant est prévenu</h2>
        <p>
          Par e-mail, à l&apos;adresse de son compte, depuis une adresse yummizy.com. Il a 14 jours pour répondre. Sans
          réponse, un nouveau tirage a lieu. On ne demande jamais de carte bancaire, de mot de passe ni de paiement.
        </p>
      </section>

      <section>
        <h2>Tes données</h2>
        <p>
          On utilise l&apos;e-mail de ton compte et, si tu nous l&apos;envoies, ton pseudo, seulement pour le tirage et pour
          prévenir le gagnant. Les pseudos sont effacés une fois le lot remis. Le nom du gagnant n&apos;est publié
          qu&apos;avec son accord. Pour ne pas participer au tirage ou faire effacer tes données : contact@yummizy.com.
        </p>
      </section>

      <section>
        <h2>TikTok, Instagram et Facebook</h2>
        <p>Ce jeu n&apos;est ni organisé, ni géré, ni parrainé par TikTok, Instagram ou Facebook, qui n&apos;en sont pas responsables.</p>
      </section>
    </article>
  );
}
