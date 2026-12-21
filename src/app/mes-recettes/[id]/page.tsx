import type { Metadata } from "next";
import { gestesParEtape } from "@/lib/gestes";
import { VoirGeste } from "@/components/voir-geste";
import Link from "next/link";
import { notFound } from "next/navigation";
import { supprimerRecettePerso } from "@/app/mes-recettes/actions";
import { BoutonEnvoi } from "@/components/bouton-semaine";
import { IconeHorloge, IconeRetour, IconeToque } from "@/components/icones";
import { formaterQuantite } from "@/lib/courses";
import { DIFFICULTES, formaterDuree } from "@/lib/libelles";
import { profilConnecte } from "@/lib/profil";
import { mesRecettesPerso } from "@/lib/recettes-perso";

export const dynamic = "force-dynamic";
export const metadata: Metadata = { title: "Ma recette" };

export default async function PageRecettePerso({ params }: PageProps<"/mes-recettes/[id]">) {
  const { id } = await params;
  const profil = await profilConnecte();
  if (!profil) notFound();
  const recette = (await mesRecettesPerso(profil.id)).find((r) => r.id === id);
  if (!recette) notFound();

  const gestes = gestesParEtape(recette.etapes);
  return (
    <article className="mx-auto flex max-w-2xl flex-col gap-6">
      <Link href="/mes-recettes" className="inline-flex min-h-11 items-center gap-1 self-start text-sm font-medium text-gris hover:text-encre">
        <IconeRetour />
        Mes recettes
      </Link>
      <header className="flex flex-col gap-3">
        <p className="text-sm font-medium tracking-wide text-terracotta uppercase">Ma recette · visible par toi seul</p>
        <h1 className="font-titre text-3xl leading-tight font-extrabold">{recette.titre}</h1>
        {(recette.credit_source || recette.source_url) && (
          <p className="-mt-1 text-sm text-gris">
            Inspirée de{" "}
            {recette.source_url ? (
              <a href={recette.source_url} target="_blank" rel="noopener noreferrer" className="font-medium text-sauge underline underline-offset-4">
                {recette.credit_source ?? "la source"}
              </a>
            ) : (
              recette.credit_source
            )}
          </p>
        )}
        {recette.description && <p className="text-lg text-gris">{recette.description}</p>}
        <ul className="flex flex-wrap gap-2 text-sm">
          <li className="inline-flex items-center gap-1.5 rounded-full bg-carte px-3 py-1.5">
            <IconeHorloge /> {formaterDuree(recette.temps_preparation_min + recette.temps_cuisson_min)}
          </li>
          <li className="inline-flex items-center gap-1.5 rounded-full bg-carte px-3 py-1.5">
            <IconeToque /> {DIFFICULTES[recette.difficulte]}
          </li>
        </ul>
      </header>
      <section className="rounded-carte border border-trait bg-carte p-5">
        <h2 className="font-titre text-xl font-extrabold">
          Ingrédients <span className="font-sans text-base font-normal text-gris">pour {recette.portions} pers.</span>
        </h2>
        <ul className="mt-3 divide-y divide-trait">
          {recette.ingredients.map((i, n) => (
            <li key={n} className="flex justify-between gap-4 py-2.5">
              <span>{i.nom}</span>
              <span className="shrink-0 text-gris">{formaterQuantite(i.quantite, i.unite)}</span>
            </li>
          ))}
        </ul>
      </section>
      <section>
        <h2 className="font-titre text-xl font-extrabold">Étapes</h2>
        <ol className="mt-3 flex flex-col gap-4">
          {recette.etapes.map((etape, n) => (
            <li key={n} className="flex gap-4">
              <span className="flex size-8 shrink-0 items-center justify-center rounded-full bg-sauge font-semibold text-white">{n + 1}</span>
              <div className="min-w-0 pt-1">
                <p>{etape}</p>
                {gestes[n].map((g) => (
                  <VoirGeste key={g.id} geste={{ id: g.id, titre: g.titre, conseils: g.conseils, youtube: g.youtube, auteur: g.auteur, fichier: g.fichier }} />
                ))}
              </div>
            </li>
          ))}
        </ol>
      </section>
      <p className="text-xs text-gris">Recette lue et réécrite par une IA : vérifie les quantités avant de cuisiner.</p>
      <form action={supprimerRecettePerso.bind(null, recette.id)}>
        <BoutonEnvoi className="min-h-11 text-sm font-medium text-terracotta underline-offset-4 hover:underline">
          Supprimer cette recette
        </BoutonEnvoi>
      </form>
    </article>
  );
}
