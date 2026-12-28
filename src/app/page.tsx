import Link from "next/link";
import { ALLERGENES } from "@/lib/allergenes";
import { Suspense } from "react";
import { CarteRecette } from "@/components/carte-recette";
import { Filtres } from "@/components/filtres";
import { DIFFICULTES, REGIMES, TYPES_REPAS, type Difficulte, type TypeRepas } from "@/lib/libelles";
import { profilConnecte } from "@/lib/profil";
import { chercherRecettes, origineDisponibles } from "@/lib/recettes";
import { mesFavoris, notesMoyennes } from "@/lib/avis";
import { SAISON, saisonActive } from "@/lib/saison";
import { langueActuelle, traducteur } from "@/i18n/serveur";
import { insecable } from "@/lib/typo";

const nombreOuRien = (valeur?: string) => {
  const n = Number(valeur);
  return Number.isFinite(n) && n > 0 ? n : undefined;
};

export default async function PageRecettes({ searchParams }: PageProps<"/">) {
  const params = await searchParams;
  const lire = (cle: string) => (typeof params[cle] === "string" ? (params[cle] as string) : undefined);
  const difficulte = lire("difficulte");
  const compteSupprime = lire("compte") === "supprime";

  const [profil, origines, t, langue] = await Promise.all([
    profilConnecte(),
    origineDisponibles(),
    traducteur(),
    langueActuelle(),
  ]);
  // Le régime et l'objectif du profil filtrent le feed automatiquement.
  const restrictions = profil?.regimes ?? [];
  const objectif = profil?.objectif ?? null;
  const adaptations = [
    ...restrictions.map((r) => t(REGIMES[r])),
    ...(objectif ? [t(REGIMES[objectif])] : []),
    ...(profil?.allergies ?? []).map((a) => t("sans {aliment}", { aliment: t(ALLERGENES[a]).toLowerCase() })),
    ...(profil?.aliments_evites ?? []).map((a) => t("sans {aliment}", { aliment: a.toLowerCase() })),
  ];

  const voirFavoris = lire("favoris") === "1" && profil != null;
  const [favoris, moyennes] = await Promise.all([profil ? mesFavoris(profil.id) : ([] as string[]), notesMoyennes()]);

  const filtresRecherche = {
    recherche: lire("q"),
    typeRepas: (lire("repas") ?? "") in TYPES_REPAS ? (lire("repas") as TypeRepas) : undefined,
    // « 60plus » : 1 h et plus ; sinon un nombre de minutes maximum.
    tempsMax: lire("temps") === "60plus" ? undefined : nombreOuRien(lire("temps")),
    tempsMin: lire("temps") === "60plus" ? 60 : undefined,
    difficulte: difficulte && difficulte in DIFFICULTES ? (difficulte as Difficulte) : undefined,
    origine: lire("origine"),
    restrictions,
    objectif,
    allergies: profil?.allergies,
    alimentsEvites: profil?.aliments_evites,
    cuisinesPreferees: profil?.cuisines_preferees,
    equipements: profil?.equipements ?? null,
  };
  const trouvees = await chercherRecettes(filtresRecherche);

  const enSaison = saisonActive();
  const voirSaison = enSaison && lire("saison") === SAISON.cle;
  // Les recettes de saison gardent régime, allergies et goûts, mais pas l'objectif
  // (prise de masse, sèche) : sinon il n'en resterait presque aucune.
  const deSaison = (liste: typeof trouvees) => liste.filter((r) => SAISON.slugs.includes(r.slug));
  const trouveesSaison =
    enSaison && objectif ? deSaison(await chercherRecettes({ ...filtresRecherche, objectif: null })) : deSaison(trouvees);
  const recettes = (voirSaison ? trouveesSaison : trouvees).filter((r) => !voirFavoris || favoris.includes(r.slug));
  // Bandeau de saison en haut du feed, seulement sans recherche ni filtre.
  const sansFiltre = !["q", "repas", "temps", "difficulte", "origine", "favoris", "saison"].some((c) => lire(c));
  const recettesSaison = enSaison && sansFiltre ? trouveesSaison : [];

  return (
    <div className="flex flex-col gap-6">
      <section className="flex flex-col gap-1">
        <h1 className="font-titre text-3xl font-extrabold md:text-4xl">
          {insecable(profil?.prenom ? t("Qu'est-ce qu'on mange, {prenom} ?", { prenom: profil.prenom }) : t("Qu'est-ce qu'on mange ?"))}
        </h1>
        <p className="text-gris">
          {t("Des recettes simples, rapides et économiques.")}{" "}
          {profil && (
            <Link href="/mes-recettes" className="font-medium whitespace-nowrap text-sauge underline underline-offset-4">
              {t("+ Ajouter ma recette")}
            </Link>
          )}
        </p>
      </section>

      {compteSupprime && (
        <p role="status" className="rounded-xl bg-pousse-clair px-4 py-3 text-sm text-pousse-fonce">
          {t("Ton compte et tes données ont bien été supprimés.")}
        </p>
      )}

      <Suspense>
        <Filtres origines={origines} connecte={profil != null} saison={enSaison} />
      </Suspense>

      {adaptations.length > 0 && (
        <p className="text-sm text-gris">
          {t("Adapté à ton profil : {liste}.", { liste: adaptations.join(", ") })}{" "}
          <Link href="/profil" className="font-medium text-sauge underline underline-offset-4">
            {t("Modifier")}
          </Link>
        </p>
      )}

      {recettesSaison.length > 0 && (
        <section className="noel relative -mx-4 overflow-hidden px-4 py-6 text-white sm:mx-0 sm:rounded-carte sm:px-6">
          <span aria-hidden="true" className="noel-flocons" />
          <div className="relative flex flex-wrap items-end justify-between gap-3">
            <div>
              <h2 className="font-titre text-2xl font-extrabold md:text-3xl">{t(SAISON.titre)}</h2>
              <p className="mt-1 text-white/85">{t(SAISON.sousTitre)}</p>
            </div>
            <Link
              href={`/?saison=${SAISON.cle}`}
              scroll={false}
              className="inline-flex min-h-11 items-center rounded-full bg-white px-5 text-sm font-semibold text-[#a4161a] hover:bg-[#fff3d6]"
            >
              {t("Voir les {n} recettes", { n: recettesSaison.length })}
            </Link>
          </div>
          <ul className="relative mt-4 flex snap-x gap-3 overflow-x-auto pb-2">
            {recettesSaison.slice(0, 10).map((r) => (
              <li key={r.slug} className="flex w-64 shrink-0 snap-start text-encre">
                <CarteRecette recette={r} note={moyennes[r.slug]} favori={favoris.includes(r.slug)} t={t} langue={langue} />
              </li>
            ))}
          </ul>
        </section>
      )}

      {recettes.length === 0 ? (
        <div className="rounded-carte border border-dashed border-trait p-8 text-center">
          {voirFavoris && favoris.length === 0 ? (
            <>
              <p className="font-titre text-xl">{t("Pas encore de favori.")}</p>
              <p className="mt-1 text-gris">{t("Ouvre une recette et appuie sur « Favori » pour la retrouver ici.")}</p>
            </>
          ) : (
            <>
              <p className="font-titre text-xl">{t("Aucune recette ne correspond.")}</p>
              <p className="mt-1 text-gris">{t("Essaie d'enlever un filtre ou de chercher un autre mot.")}</p>
            </>
          )}
        </div>
      ) : (
        <>
          <p className="text-sm text-gris" aria-live="polite">
            {recettes.length > 1 ? t("{n} recettes", { n: recettes.length }) : t("{n} recette", { n: recettes.length })}
          </p>
          <ul className="grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-3">
            {recettes.map((r) => (
              <li key={r.slug} className="flex">
                <CarteRecette recette={r} note={moyennes[r.slug]} favori={favoris.includes(r.slug)} t={t} langue={langue} />
              </li>
            ))}
          </ul>
        </>
      )}
    </div>
  );
}
