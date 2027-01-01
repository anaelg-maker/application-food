import { besoinsDe, EQUIPEMENTS, faisabilite, LIBELLES_EQUIPEMENT } from "@/lib/equipement";
import type { Metadata } from "next";
import { gestesParEtape } from "@/lib/gestes";
import { VoirGeste } from "@/components/voir-geste";
import Link from "next/link";
import { notFound } from "next/navigation";
import { IconeCoche, IconeCoeur, IconeEtoile, IconeHorloge, IconeRetour, IconeToque } from "@/components/icones";
import { basculerFavori, direFaite, noter, refaite } from "@/app/recettes/avis-actions";
import { maNote, mesFavoris, mesRecettesFaites, notesMoyennes } from "@/lib/avis";
import { DIFFICULTES, REGIMES, formaterDuree, libelleCuisine } from "@/lib/libelles";
import { ajouterALaSemaine, retirerDeLaSemaine } from "@/app/semaine/actions";
import { BoutonEnvoi } from "@/components/bouton-semaine";
import { profilConnecte } from "@/lib/profil";
import { ALLERGENES, allergenesDeLaRecette } from "@/lib/allergenes";
import { NOM_APPLI } from "@/lib/appli";
import { formaterQuantite } from "@/lib/courses";
import { donneesStructurees, enJsonLd } from "@/lib/donnees-structurees";
import { pseudoCreateur, trouverRecette } from "@/lib/recettes";
import { adapterRecette, compatible } from "@/lib/regimes";
import { maSemaine } from "@/lib/semaine";
import { localeDe } from "@/i18n/langues";
import { langueActuelle, traducteur } from "@/i18n/serveur";

export async function generateMetadata({ params }: PageProps<"/recettes/[slug]">): Promise<Metadata> {
  const recette = await trouverRecette((await params).slug);
  const t = await traducteur();
  if (!recette) return { title: t("Recette introuvable") };
  const { titre, description, slug, image_url: image } = recette;
  const url = `/recettes/${encodeURIComponent(slug)}`;
  return {
    title: titre,
    description,
    alternates: { canonical: url },
    openGraph: { type: "article", url, siteName: NOM_APPLI, title: titre, description, images: image ? [image] : undefined },
    twitter: { card: "summary_large_image" },
  };
}


export default async function PageRecette({ params }: PageProps<"/recettes/[slug]">) {
  const origine = await trouverRecette((await params).slug);
  if (!origine) notFound();

  const [profil, t, langue] = await Promise.all([profilConnecte(), traducteur(), langueActuelle()]);
  const locale = localeDe(langue);
  const restrictions = profil?.regimes ?? [];
  const { recette, remplacements } = adapterRecette(origine, restrictions);
  const incompatibles = restrictions.filter((r) => !compatible(origine, recette, [r]));
  const [semaine, favoris, faites, note, moyennes] = profil
    ? await Promise.all([
        maSemaine(profil.id),
        mesFavoris(profil.id),
        mesRecettesFaites(profil.id),
        maNote(profil.id, recette.slug),
        notesMoyennes(),
      ])
    : ([[], [] as string[], [] as string[], null, await notesMoyennes()] as const);
  const estFavori = favoris.includes(recette.slug);
  const estFaite = faites.includes(recette.slug);
  const moyenne = moyennes[recette.slug];
  const dansLaSemaine = semaine.some((s) => s.recette.slug === recette.slug);
  const allergenes = allergenesDeLaRecette(recette.ingredients);
  const alerte = allergenes.filter((a) => profil?.allergies.includes(a));
  const gestes = gestesParEtape(recette.etapes_fr ?? recette.etapes);
  const besoins = besoinsDe(recette.titre, recette.etapes_fr ?? recette.etapes);
  const cuisine = faisabilite(besoins, profil?.equipements ?? null);
  const manquants = profil?.equipements
    ? EQUIPEMENTS.filter((e) => besoins[e] && !profil.equipements!.includes(e))
    : [];

  return (
    <article className="mx-auto flex max-w-2xl flex-col gap-6">
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: enJsonLd(donneesStructurees(recette, { t, langue, locale, moyenne })) }}
      />
      <Link href="/" className="inline-flex min-h-11 items-center gap-1 self-start text-sm font-medium text-gris hover:text-encre">
        <IconeRetour />
        {t("Toutes les recettes")}
      </Link>

      {recette.image_url && (
        <figure className="-mx-4 sm:mx-0">
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img
            src={recette.image_url}
            alt={recette.titre}
            className="aspect-[16/10] w-full object-cover sm:rounded-carte"
          />
          {recette.image_credit && (
            <figcaption className="mt-1.5 px-4 text-xs text-gris sm:px-0">
              {recette.image_credit.startsWith("Image") ? "" : t("Photo : ")}
              {recette.image_source_url ? (
                <a href={recette.image_source_url} target="_blank" rel="noopener noreferrer" className="underline underline-offset-2">
                  {t(recette.image_credit)}
                </a>
              ) : (
                t(recette.image_credit)
              )}
            </figcaption>
          )}
        </figure>
      )}

      <header className="flex flex-col gap-3">
        <p className="text-sm font-medium tracking-wide text-terracotta uppercase">
          {libelleCuisine(recette.origine, t, langue)}
        </p>
        <h1 className="font-titre text-3xl leading-tight font-extrabold md:text-4xl">{recette.titre}</h1>
        {recette.credit_source && (
          <p className="-mt-1 text-sm text-gris">
            {t("Inspirée de")}{" "}
            {recette.credit_source_url ? (
              <a
                href={recette.credit_source_url}
                target="_blank"
                rel="noopener noreferrer"
                className="font-medium text-sauge underline underline-offset-4"
              >
                {recette.credit_source}
              </a>
            ) : (
              <span className="font-medium text-encre">{recette.credit_source}</span>
            )}
            {" · "}
            <Link
              href={`/createurs/${encodeURIComponent(pseudoCreateur(recette.credit_source))}`}
              className="font-medium text-sauge underline underline-offset-4"
            >
              {t("Toutes ses recettes")}
            </Link>
          </p>
        )}
        <p className="text-lg text-gris">{recette.description}</p>
        <ul className="flex flex-wrap gap-2 text-sm">
          <li className="inline-flex items-center gap-1.5 rounded-full bg-carte px-3 py-1.5">
            <IconeHorloge /> {formaterDuree(recette.temps_total_min)}
          </li>
          <li className="inline-flex items-center gap-1.5 rounded-full bg-carte px-3 py-1.5">
            <IconeToque /> {t(DIFFICULTES[recette.difficulte])}
          </li>
          {moyenne && (
            <li className="inline-flex items-center gap-1.5 rounded-full bg-carte px-3 py-1.5">
              <IconeEtoile plein className="size-4 text-terracotta" />
              {moyenne.moyenne.toLocaleString(locale)} ({t("{n} avis", { n: moyenne.nombre })})
            </li>
          )}
        </ul>
        {recette.regimes.length > 0 && (
          <ul className="flex flex-wrap gap-2 text-xs" aria-label={t("Régimes compatibles")}>
            {recette.regimes.map((r) => (
              <li key={r} className="rounded-full bg-pousse-clair px-2.5 py-1 font-medium text-pousse-fonce">
                {t(REGIMES[r])}
              </li>
            ))}
          </ul>
        )}
        <div className="mt-1 flex flex-wrap items-center gap-3">
        <form action={(dansLaSemaine ? retirerDeLaSemaine : ajouterALaSemaine).bind(null, recette.slug)}>
          {dansLaSemaine ? (
            <div className="flex flex-wrap items-center gap-3">
              <span className="inline-flex min-h-12 items-center gap-2 rounded-full bg-pousse-clair px-5 font-semibold text-pousse-fonce">
                <IconeCoche />
                {t("Dans ma semaine")}
              </span>
              <BoutonEnvoi className="min-h-11 text-sm font-medium text-gris underline-offset-4 hover:underline">
                {t("Retirer")}
              </BoutonEnvoi>
            </div>
          ) : (
            <BoutonEnvoi className="min-h-12 w-full rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce sm:w-auto">
              {t("Ajouter à ma semaine")}
            </BoutonEnvoi>
          )}
        </form>
        <form action={basculerFavori.bind(null, recette.slug, estFavori)}>
          <BoutonEnvoi
            enCours="…"
            aria-pressed={estFavori}
            className={`inline-flex min-h-12 items-center gap-2 rounded-full border px-5 font-semibold ${
              estFavori ? "border-terracotta bg-terracotta-clair text-terracotta" : "border-trait bg-carte hover:border-terracotta"
            }`}
          >
            <IconeCoeur plein={estFavori} />
            {estFavori ? t("Dans mes favoris") : t("Favori")}
          </BoutonEnvoi>
        </form>
        </div>
      </header>

      {recette.kcal_par_portion != null && (
        <section aria-label={t("Valeurs nutritionnelles")} className="rounded-carte border border-trait bg-carte p-4">
          <dl className="grid grid-cols-4 gap-2 text-center">
            {[
              [t("Calories"), `${recette.kcal_par_portion}`, "kcal"],
              [t("Protéines"), recette.proteines_g, "g"],
              [t("Glucides"), recette.glucides_g, "g"],
              [t("Lipides"), recette.lipides_g, "g"],
            ].map(([libelle, valeur, unite]) => (
              <div key={libelle as string}>
                <dt className="text-xs text-gris">{libelle}</dt>
                <dd className="font-titre text-xl font-extrabold">
                  {valeur == null ? "–" : `${Number(valeur).toLocaleString(locale)}`}
                  <span className="ml-0.5 font-sans text-xs font-normal text-gris">{unite}</span>
                </dd>
              </div>
            ))}
          </dl>
          <p className="mt-2 text-center text-xs text-gris">{recette.macros_estimees === false
              ? recette.credit_source
                ? t("Par portion, chiffres de {source}.", { source: recette.credit_source })
                : t("Par portion, chiffres de la créatrice ou du créateur.")
              : t("Par portion, valeurs estimées.")}
          </p>
        </section>
      )}

      {remplacements.length > 0 && (
        <p role="status" className="rounded-xl bg-pousse-clair px-4 py-3 text-sm text-pousse-fonce">
          <strong>{t("Version adaptée à ton régime")}</strong> :{" "}
          {remplacements
            .map((r) => t("{avant} remplacé par {apres}", { avant: t(r.remplace).toLowerCase(), apres: t(r.par).toLowerCase() }))
            .join(", ")}
          .
        </p>
      )}

      {incompatibles.length === 0 && (restrictions.includes("halal") || restrictions.includes("casher")) && (
        <p className="rounded-xl bg-creme-fonce/60 px-4 py-3 text-sm text-gris">
          {restrictions.includes("casher")
            ? t("Casher : prends la viande chez un boucher casher et des produits certifiés casher (fromage, bouillon, chocolat…).")
            : t("Halal : prends la viande chez un boucher halal et des produits certifiés halal (bouillon, fromage, bonbons…).")}
        </p>
      )}

      {incompatibles.length > 0 && (
        <p role="alert" className="rounded-xl bg-terracotta-clair px-4 py-3 text-sm font-medium text-terracotta">
          {t("Attention : cette recette n'est pas {regimes}, comme indiqué dans ton profil.", {
            regimes: incompatibles.map((r) => t(REGIMES[r]).toLowerCase()).join(t(" ni ")),
          })}
        </p>
      )}

      {!cuisine.faisable && manquants.length > 0 && (
        <p role="alert" className="rounded-xl bg-terracotta-clair px-4 py-3 text-sm font-medium text-terracotta">
          {t("Attention : il faut un appareil que tu n'as pas indiqué dans ton profil ({appareils}).", {
            appareils: manquants.map((e) => t(LIBELLES_EQUIPEMENT[e]).toLowerCase()).join(", "),
          })}
        </p>
      )}

      {cuisine.faisable &&
        cuisine.astuces.map((astuce) => (
          <p key={astuce} className="rounded-xl bg-pousse-clair px-4 py-3 text-sm text-pousse-fonce">
            {t(astuce)}
          </p>
        ))}

      {alerte.length > 0 && (
        <p role="alert" className="rounded-xl bg-terracotta-clair px-4 py-3 text-sm font-medium text-terracotta">
          {t("Attention : cette recette contient {allergenes}, indiqué dans tes allergies.", {
            allergenes: alerte.map((a) => t(ALLERGENES[a]).toLowerCase()).join(", "),
          })}
        </p>
      )}

      <section className="rounded-carte border border-trait bg-carte p-5">
        <h2 className="font-titre text-xl font-extrabold">
          {t("Ingrédients")}{" "}
          <span className="font-sans text-base font-normal text-gris">{t("pour {n} pers.", { n: recette.portions })}</span>
        </h2>
        <ul className="mt-3 divide-y divide-trait">
          {recette.ingredients.map((i) => (
            <li key={i.nom} className="flex justify-between gap-4 py-2.5">
              <span>
                {t(i.nom)}
                {i.precision && <span className="text-gris"> ({t(i.precision)})</span>}
              </span>
              <span className="shrink-0 text-gris">{formaterQuantite(i.quantite, i.unite, t, locale)}</span>
            </li>
          ))}
        </ul>
        {allergenes.length > 0 && (
          <p className="mt-3 text-sm text-gris">
            {t("Allergènes repérés : {allergenes}. Vérifie toujours les étiquettes des produits.", {
              allergenes: allergenes.map((a) => t(ALLERGENES[a]).toLowerCase()).join(", "),
            })}
          </p>
        )}
      </section>

      <section>
        <h2 className="font-titre text-xl font-extrabold">{t("Étapes")}</h2>
        <ol className="mt-3 flex flex-col gap-4">
          {recette.etapes.map((etape, n) => (
            <li key={n} id={`etape-${n + 1}`} className="flex scroll-mt-24 gap-4">
              <span className="flex size-8 shrink-0 items-center justify-center rounded-full bg-sauge font-semibold text-white">
                {n + 1}
              </span>
              <div className="min-w-0 pt-1">
                <p>{etape}</p>
                {gestes[n].map((g) => (
                  <VoirGeste key={g.id} geste={{ id: g.id, titre: t(g.titre), conseils: g.conseils.map((c) => t(c)), youtube: g.youtube, auteur: g.auteur, fichier: g.fichier }} />
                ))}
              </div>
            </li>
          ))}
        </ol>
      </section>

      <section className="rounded-carte border border-trait bg-carte p-5">
        <h2 className="font-titre text-xl font-extrabold">{t("Ton avis")}</h2>
        {!estFaite ? (
          <div className="mt-2 flex flex-col gap-3">
            <p className="text-gris">
              {t(
                "Les notes sont réservées à celles et ceux qui ont cuisiné la recette. Les ingrédients utilisés seront aussi déduits de ton placard.",
              )}
            </p>
            <form action={direFaite.bind(null, recette.slug)}>
              <BoutonEnvoi className="min-h-12 rounded-full border border-sauge px-6 font-semibold text-sauge-fonce hover:bg-sauge-clair">
                {t("Je l'ai faite")}
              </BoutonEnvoi>
            </form>
          </div>
        ) : (
          <div className="mt-2 flex flex-col gap-2">
            <p className="text-gris">{note ? t("Merci pour ta note ! Tu peux la changer.") : t("Tu l'as faite : quelle note lui donnes-tu ?")}</p>
            <div className="flex gap-1" role="group" aria-label={t("Ta note sur 5")}>
              {[1, 2, 3, 4, 5].map((n) => (
                <form key={n} action={noter.bind(null, recette.slug, n)}>
                  <BoutonEnvoi
                    enCours="…"
                    aria-label={t("{n} sur 5", { n })}
                    aria-pressed={note === n}
                    className="flex size-12 items-center justify-center rounded-full text-terracotta hover:bg-terracotta-clair"
                  >
                    <IconeEtoile plein={note != null && n <= note} className="size-8" />
                  </BoutonEnvoi>
                </form>
              ))}
            </div>
            <form action={refaite.bind(null, recette.slug)}>
              <BoutonEnvoi className="min-h-11 text-sm font-medium text-sauge underline-offset-4 hover:underline">
                {t("Je l'ai refaite : déduire les ingrédients du placard")}
              </BoutonEnvoi>
            </form>
          </div>
        )}
      </section>

    </article>
  );
}
