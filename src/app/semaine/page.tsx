import type { Metadata } from "next";
import Link from "next/link";
import { changerPortions, retirerDeLaSemaine } from "@/app/semaine/actions";
import { BoutonEnvoi } from "@/components/bouton-semaine";
import { IconeHorloge } from "@/components/icones";
import { formaterDuree, formaterPrix } from "@/lib/libelles";
import { profilConnecte } from "@/lib/profil";
import { coutTotal, lundiDeLaSemaine, maSemaine } from "@/lib/semaine";
import { supabaseEstConfigure } from "@/lib/supabase/config";

// Page propre à chaque personne : toujours calculée à la demande.
export const dynamic = "force-dynamic";

export const metadata: Metadata = { title: "Ma semaine" };

const formaterJour = (iso: string) =>
  new Date(`${iso}T12:00:00Z`).toLocaleDateString("fr-FR", { day: "numeric", month: "long", timeZone: "UTC" });

function JaugeBudget({ total, budget }: { total: number; budget: number | null }) {
  if (budget === null || budget <= 0) {
    return (
      <div className="rounded-carte border border-trait bg-carte p-5">
        <p className="text-sm text-gris">Coût estimé de la semaine</p>
        <p className="font-titre text-3xl font-semibold">{formaterPrix(total)}</p>
        <p className="mt-2 text-sm text-gris">
          <Link href="/profil" className="font-medium text-sauge underline underline-offset-4">
            Indique ton budget
          </Link>{" "}
          pour voir si ta semaine rentre dedans.
        </p>
      </div>
    );
  }

  const depasse = total > budget;
  const part = Math.min(100, Math.round((total / budget) * 100));
  return (
    <div className="rounded-carte border border-trait bg-carte p-5">
      <div className="flex items-end justify-between gap-4">
        <div>
          <p className="text-sm text-gris">Coût estimé de la semaine</p>
          <p className="font-titre text-3xl font-semibold">{formaterPrix(total)}</p>
        </div>
        <p className="pb-1 text-sm text-gris">sur {formaterPrix(budget)}</p>
      </div>
      <div
        role="meter"
        aria-label="Budget utilisé"
        aria-valuemin={0}
        aria-valuemax={100}
        aria-valuenow={part}
        className="mt-3 h-3 overflow-hidden rounded-full bg-creme-fonce"
      >
        <div className={`h-full rounded-full ${depasse ? "bg-terracotta" : "bg-sauge"}`} style={{ width: `${part}%` }} />
      </div>
      <p className={`mt-2 text-sm font-medium ${depasse ? "text-terracotta" : "text-sauge-fonce"}`}>
        {depasse
          ? `Tu dépasses ton budget de ${formaterPrix(total - budget)}.`
          : `Il te reste ${formaterPrix(budget - total)}.`}
      </p>
    </div>
  );
}

export default async function PageSemaine() {
  const profil = await profilConnecte();

  if (!profil) {
    return (
      <div className="mx-auto flex max-w-sm flex-col items-center gap-4 py-12 text-center">
        <h1 className="font-titre text-3xl font-semibold">Ma semaine</h1>
        <p className="text-gris">
          {supabaseEstConfigure
            ? "Crée un compte pour choisir tes recettes de la semaine et suivre ton budget."
            : "Mode démo : la semaine sera disponible dès que Supabase sera branché."}
        </p>
        {supabaseEstConfigure && (
          <Link
            href="/inscription"
            className="inline-flex min-h-12 w-full items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
          >
            Créer un compte
          </Link>
        )}
      </div>
    );
  }

  const semaine = await maSemaine(profil.id);
  const total = coutTotal(semaine);

  return (
    <div className="mx-auto flex max-w-2xl flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-semibold">Ma semaine</h1>
        <p className="mt-1 text-gris">Semaine du {formaterJour(lundiDeLaSemaine())}</p>
      </div>

      <JaugeBudget total={total} budget={profil.budget_hebdo_euros} />

      {semaine.length === 0 ? (
        <div className="rounded-carte border border-dashed border-trait p-8 text-center">
          <p className="font-titre text-xl">Ta semaine est vide.</p>
          <p className="mt-1 text-gris">
            Ouvre une recette et appuie sur « Ajouter à ma semaine ».
          </p>
          <Link
            href="/"
            className="mt-4 inline-flex min-h-12 items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
          >
            Voir les recettes
          </Link>
        </div>
      ) : (
        <>
          <ul className="flex flex-col gap-3">
            {semaine.map(({ recette, portions }) => (
              <li key={recette.slug} className="flex flex-col gap-3 rounded-carte border border-trait bg-carte p-4">
                <div className="flex items-start justify-between gap-4">
                  <div>
                    <Link
                      href={`/recettes/${recette.slug}`}
                      className="block font-titre text-lg font-semibold hover:text-sauge-fonce"
                    >
                      {recette.titre}
                    </Link>
                    <p className="mt-0.5 flex items-center gap-1 text-sm text-gris">
                      <IconeHorloge /> {formaterDuree(recette.temps_total_min)}
                    </p>
                  </div>
                  <p className="shrink-0 font-semibold text-terracotta">
                    {formaterPrix(recette.cout_par_portion_euros * portions)}
                  </p>
                </div>
                <div className="flex items-center justify-between gap-4">
                  <div className="flex items-center gap-1" role="group" aria-label={`Portions de ${recette.titre}`}>
                    <form action={changerPortions.bind(null, recette.slug, portions - 1)}>
                      <BoutonEnvoi
                        enCours="…"
                        disabled={portions <= 1}
                        aria-label="Une portion de moins"
                        className="size-11 rounded-full border border-trait text-lg font-semibold hover:border-sauge"
                      >
                        −
                      </BoutonEnvoi>
                    </form>
                    <span className="min-w-20 text-center text-sm" aria-live="polite">
                      {portions} portion{portions > 1 ? "s" : ""}
                    </span>
                    <form action={changerPortions.bind(null, recette.slug, portions + 1)}>
                      <BoutonEnvoi
                        enCours="…"
                        disabled={portions >= 24}
                        aria-label="Une portion de plus"
                        className="size-11 rounded-full border border-trait text-lg font-semibold hover:border-sauge"
                      >
                        +
                      </BoutonEnvoi>
                    </form>
                  </div>
                  <form action={retirerDeLaSemaine.bind(null, recette.slug)}>
                    <BoutonEnvoi className="min-h-11 text-sm font-medium text-gris underline-offset-4 hover:underline">
                      Retirer
                    </BoutonEnvoi>
                  </form>
                </div>
              </li>
            ))}
          </ul>
          <Link
            href="/courses"
            className="inline-flex min-h-12 items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
          >
            Voir ma liste de courses
          </Link>
          <p className="text-center text-sm text-gris">Prix estimés d&apos;après le coût moyen des ingrédients.</p>
        </>
      )}
    </div>
  );
}
