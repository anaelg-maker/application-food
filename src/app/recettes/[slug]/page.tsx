import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { IconeCoche, IconeHorloge, IconeRetour, IconeToque } from "@/components/icones";
import { DIFFICULTES, REGIMES, formaterDuree, formaterPrix, libelleOrigine } from "@/lib/libelles";
import { ajouterALaSemaine, retirerDeLaSemaine } from "@/app/semaine/actions";
import { BoutonEnvoi } from "@/components/bouton-semaine";
import { profilConnecte } from "@/lib/profil";
import { trouverRecette } from "@/lib/recettes";
import { maSemaine } from "@/lib/semaine";

export async function generateMetadata({ params }: PageProps<"/recettes/[slug]">): Promise<Metadata> {
  const recette = await trouverRecette((await params).slug);
  return { title: recette?.titre ?? "Recette introuvable" };
}

const formaterQuantite = (quantite: number | null, unite: string | null) => {
  if (quantite === null) return unite ?? "";
  const nombre = quantite.toLocaleString("fr-FR");
  if (!unite || unite === "pièce") return nombre;
  return `${nombre} ${unite}`;
};

export default async function PageRecette({ params }: PageProps<"/recettes/[slug]">) {
  const recette = await trouverRecette((await params).slug);
  if (!recette) notFound();

  const profil = await profilConnecte();
  const semaine = profil ? await maSemaine(profil.id) : [];
  const dansLaSemaine = semaine.some((s) => s.recette.slug === recette.slug);

  return (
    <article className="mx-auto flex max-w-2xl flex-col gap-6">
      <Link href="/" className="inline-flex min-h-11 items-center gap-1 self-start text-sm font-medium text-gris hover:text-encre">
        <IconeRetour />
        Toutes les recettes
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
              Photo :{" "}
              {recette.image_source_url ? (
                <a href={recette.image_source_url} target="_blank" rel="noopener noreferrer" className="underline underline-offset-2">
                  {recette.image_credit}
                </a>
              ) : (
                recette.image_credit
              )}
            </figcaption>
          )}
        </figure>
      )}

      <header className="flex flex-col gap-3">
        <p className="text-sm font-medium tracking-wide text-terracotta uppercase">
          Cuisine {libelleOrigine(recette.origine).toLowerCase()}
        </p>
        <h1 className="font-titre text-3xl leading-tight font-semibold md:text-4xl">{recette.titre}</h1>
        {recette.credit_source && (
          <p className="-mt-1 text-sm text-gris">
            Inspirée de{" "}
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
          </p>
        )}
        <p className="text-lg text-gris">{recette.description}</p>
        <ul className="flex flex-wrap gap-2 text-sm">
          <li className="inline-flex items-center gap-1.5 rounded-full bg-carte px-3 py-1.5">
            <IconeHorloge /> {formaterDuree(recette.temps_total_min)}
          </li>
          <li className="inline-flex items-center gap-1.5 rounded-full bg-carte px-3 py-1.5">
            <IconeToque /> {DIFFICULTES[recette.difficulte]}
          </li>
          <li className="rounded-full bg-terracotta-clair px-3 py-1.5 font-medium text-terracotta">
            {formaterPrix(recette.cout_par_portion_euros)} / pers.
          </li>
        </ul>
        {recette.regimes.length > 0 && (
          <ul className="flex flex-wrap gap-2 text-xs" aria-label="Régimes compatibles">
            {recette.regimes.map((r) => (
              <li key={r} className="rounded-full bg-sauge-clair px-2.5 py-1 font-medium text-sauge-fonce">
                {REGIMES[r]}
              </li>
            ))}
          </ul>
        )}
        <form
          action={(dansLaSemaine ? retirerDeLaSemaine : ajouterALaSemaine).bind(null, recette.slug)}
          className="mt-1"
        >
          {dansLaSemaine ? (
            <div className="flex flex-wrap items-center gap-3">
              <span className="inline-flex min-h-12 items-center gap-2 rounded-full bg-sauge-clair px-5 font-semibold text-sauge-fonce">
                <IconeCoche />
                Dans ma semaine
              </span>
              <BoutonEnvoi className="min-h-11 text-sm font-medium text-gris underline-offset-4 hover:underline">
                Retirer
              </BoutonEnvoi>
            </div>
          ) : (
            <BoutonEnvoi className="min-h-12 w-full rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce sm:w-auto">
              Ajouter à ma semaine
            </BoutonEnvoi>
          )}
        </form>
      </header>

      <section className="rounded-carte border border-trait bg-carte p-5">
        <h2 className="font-titre text-xl font-semibold">
          Ingrédients <span className="font-sans text-base font-normal text-gris">pour {recette.portions} pers.</span>
        </h2>
        <ul className="mt-3 divide-y divide-trait">
          {recette.ingredients.map((i) => (
            <li key={i.nom} className="flex justify-between gap-4 py-2.5">
              <span>
                {i.nom}
                {i.precision && <span className="text-gris"> ({i.precision})</span>}
              </span>
              <span className="shrink-0 text-gris">{formaterQuantite(i.quantite, i.unite)}</span>
            </li>
          ))}
        </ul>
      </section>

      <section>
        <h2 className="font-titre text-xl font-semibold">Étapes</h2>
        <ol className="mt-3 flex flex-col gap-4">
          {recette.etapes.map((etape, n) => (
            <li key={n} className="flex gap-4">
              <span className="flex size-8 shrink-0 items-center justify-center rounded-full bg-sauge font-semibold text-white">
                {n + 1}
              </span>
              <p className="pt-1">{etape}</p>
            </li>
          ))}
        </ol>
      </section>

    </article>
  );
}
