import Link from "next/link";
import { changerPortions, retirerDeLaSemaine } from "@/app/semaine/actions";
import { BoutonEnvoi } from "@/components/bouton-semaine";
import { IconeHorloge } from "@/components/icones";
import { JaugeDepenses } from "@/components/mes-depenses";
import { mesDepenses, type BilanDepenses } from "@/lib/depenses";
import { formaterDuree } from "@/lib/libelles";
import { profilConnecte } from "@/lib/profil";
import { lundiDeLaSemaine, maSemaine } from "@/lib/semaine";
import { supabaseEstConfigure } from "@/lib/supabase/config";
import { localeDe, type Traducteur } from "@/i18n/langues";
import { langueActuelle, titreTraduit, traducteur } from "@/i18n/serveur";

// Page propre à chaque personne : toujours calculée à la demande.
export const dynamic = "force-dynamic";

export const generateMetadata = titreTraduit("Ma semaine");

const formaterJour = (iso: string, locale: string) =>
  new Date(`${iso}T12:00:00Z`).toLocaleDateString(locale, { day: "numeric", month: "long", timeZone: "UTC" });

// Pas de prix estimé : une même recette coûte plus ou moins cher selon les produits choisis.
// Le vrai total viendra des prix du magasin, quand le drive sera prêt.
function RappelBudget({ budget, bilan, t }: { budget: number | null; bilan: BilanDepenses; t: Traducteur }) {
  return (
    <div className="flex flex-col gap-2 rounded-carte border border-trait bg-carte p-5">
      <JaugeDepenses bilan={bilan} budget={budget} />
      <p className="text-sm">
        {!budget && (
          <>
            <Link href="/profil" className="font-medium text-sauge underline underline-offset-4">
              {t("Indique ton budget")}
            </Link>{" "}
            {t("pour que tes courses le respectent.")}{" "}
          </>
        )}
        <Link href="/courses" className="font-medium text-sauge underline underline-offset-4">
          {t("Ajouter un ticket de caisse")}
        </Link>
      </p>
    </div>
  );
}

export default async function PageSemaine() {
  const [profil, t, langue] = await Promise.all([profilConnecte(), traducteur(), langueActuelle()]);
  const locale = localeDe(langue);

  if (!profil) {
    return (
      <div className="mx-auto flex max-w-sm flex-col items-center gap-4 py-12 text-center">
        <h1 className="font-titre text-3xl font-extrabold">{t("Ma semaine")}</h1>
        <p className="text-gris">
          {supabaseEstConfigure
            ? t("Crée un compte pour choisir tes recettes de la semaine.")
            : t("Mode démo : la semaine sera disponible dès que Supabase sera branché.")}
        </p>
        {supabaseEstConfigure && (
          <>
          <Link
            href="/inscription"
            className="inline-flex min-h-12 w-full items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
          >
            {t("Créer un compte")}
          </Link>
          <Link href="/connexion?suite=/semaine" className="min-h-11 content-center font-medium text-sauge underline underline-offset-4">
            {t("J'ai déjà un compte")}
          </Link>
          </>
        )}
      </div>
    );
  }

  const [semaine, depenses] = await Promise.all([maSemaine(profil.id), mesDepenses(profil.id)]);

  return (
    <div className="mx-auto flex max-w-2xl flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-extrabold">{t("Ma semaine")}</h1>
        <p className="mt-1 text-gris">{t("Semaine du {jour}", { jour: formaterJour(lundiDeLaSemaine(), locale) })}</p>
      </div>

      <RappelBudget budget={profil.budget_hebdo_euros} bilan={depenses} t={t} />

      {semaine.length === 0 ? (
        <div className="rounded-carte border border-dashed border-trait p-8 text-center">
          <p className="font-titre text-xl">{t("Ta semaine est vide.")}</p>
          <p className="mt-1 text-gris">{t("Ouvre une recette et appuie sur « Ajouter à ma semaine ».")}</p>
          <Link
            href="/"
            className="mt-4 inline-flex min-h-12 items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
          >
            {t("Voir les recettes")}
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
                      className="block font-titre text-lg font-extrabold hover:text-sauge-fonce"
                    >
                      {recette.titre}
                    </Link>
                    <p className="mt-0.5 flex items-center gap-1 text-sm text-gris">
                      <IconeHorloge /> {formaterDuree(recette.temps_total_min)}
                    </p>
                  </div>
                </div>
                <div className="flex items-center justify-between gap-4">
                  <div className="flex items-center gap-1" role="group" aria-label={t("Portions de {recette}", { recette: recette.titre })}>
                    <form action={changerPortions.bind(null, recette.slug, portions - 1)}>
                      <BoutonEnvoi
                        enCours="…"
                        disabled={portions <= 1}
                        aria-label={t("Une portion de moins")}
                        className="size-11 rounded-full border border-trait text-lg font-semibold hover:border-sauge"
                      >
                        −
                      </BoutonEnvoi>
                    </form>
                    <span className="min-w-20 text-center text-sm" aria-live="polite">
                      {portions > 1 ? t("{n} portions", { n: portions }) : t("{n} portion", { n: portions })}
                    </span>
                    <form action={changerPortions.bind(null, recette.slug, portions + 1)}>
                      <BoutonEnvoi
                        enCours="…"
                        disabled={portions >= 24}
                        aria-label={t("Une portion de plus")}
                        className="size-11 rounded-full border border-trait text-lg font-semibold hover:border-sauge"
                      >
                        +
                      </BoutonEnvoi>
                    </form>
                  </div>
                  <form action={retirerDeLaSemaine.bind(null, recette.slug)}>
                    <BoutonEnvoi className="min-h-11 text-sm font-medium text-gris underline-offset-4 hover:underline">
                      {t("Retirer")}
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
            {t("Voir ma liste de courses")}
          </Link>
        </>
      )}
    </div>
  );
}
