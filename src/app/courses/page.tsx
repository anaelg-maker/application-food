import Link from "next/link";
import { ListeCourses } from "@/components/liste-courses";
import { MesDepenses } from "@/components/mes-depenses";
import { mesDepenses } from "@/lib/depenses";
import { iaDisponible } from "@/lib/import-recette";
import { listeDeCourses } from "@/lib/courses";
import { driveDuMagasin } from "@/lib/drives";
import { monPlacard } from "@/lib/placard";
import { profilConnecte } from "@/lib/profil";
import { lundiDeLaSemaine, maSemaine } from "@/lib/semaine";
import { supabaseEstConfigure } from "@/lib/supabase/config";
import { formaterQuantite } from "@/lib/courses";
import { localeDe } from "@/i18n/langues";
import { langueActuelle, titreTraduit, traducteur } from "@/i18n/serveur";

// Page propre à chaque personne : toujours calculée à la demande.
export const dynamic = "force-dynamic";

export const generateMetadata = titreTraduit("Mes courses");

export default async function PageCourses() {
  const [profil, t, langue] = await Promise.all([profilConnecte(), traducteur(), langueActuelle()]);

  if (!profil) {
    return (
      <div className="mx-auto flex max-w-sm flex-col items-center gap-4 py-12 text-center">
        <h1 className="font-titre text-3xl font-extrabold">{t("Mes courses")}</h1>
        <p className="text-gris">
          {supabaseEstConfigure
            ? t("Crée un compte : ta liste de courses se fera toute seule à partir de tes recettes de la semaine.")
            : t("Mode démo : la liste de courses sera disponible dès que Supabase sera branché.")}
        </p>
        {supabaseEstConfigure && (
          <>
          <Link
            href="/inscription"
            className="inline-flex min-h-12 w-full items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
          >
            {t("Créer un compte")}
          </Link>
          <Link href="/connexion?suite=/courses" className="min-h-11 content-center font-medium text-sauge underline underline-offset-4">
            {t("J'ai déjà un compte")}
          </Link>
          </>
        )}
      </div>
    );
  }

  const [semaine, placard, depenses] = await Promise.all([maSemaine(profil.id), monPlacard(profil.id), mesDepenses(profil.id)]);
  const locale = localeDe(langue);
  const liste = listeDeCourses(semaine, placard, (q, u) => formaterQuantite(q, u, t, locale));
  const auPlacard = liste.auPlacard;
  const drive = profil.magasin ? driveDuMagasin(profil.magasin) : null;
  // Avec une boucherie halal ou casher choisie, la viande s'achète là-bas.
  const rayons = liste.rayons.map((r) =>
    r.rayon === "boucherie" && profil.boucherie
      ? { ...r, libelle: t("Boucherie, chez {nom}", { nom: profil.boucherie.nom }) }
      : { ...r, libelle: t(r.libelle) },
  );

  return (
    <div className="mx-auto flex max-w-2xl flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-extrabold">{t("Mes courses")}</h1>
        <p className="mt-1 text-gris">
          {semaine.length > 0
            ? semaine.length > 1
              ? t("Pour {n} recettes de ta semaine.", { n: semaine.length })
              : t("Pour {n} recette de ta semaine.", { n: semaine.length })
            : t("Ta liste se remplit avec les recettes de ta semaine.")}
        </p>
      </div>

      {profil.magasin ? (
        <Link
          href="/magasin"
          className="flex items-center justify-between gap-3 rounded-carte border border-trait bg-carte p-4 hover:border-sauge"
        >
          <span className="min-w-0">
            <span className="block text-sm text-gris">{t("Tes courses chez")}</span>
            <span className="block truncate font-semibold">{profil.magasin.nom}</span>
            {drive && !drive.url && (
              <span className="block text-sm text-gris">
                {"sansDrive" in drive && drive.sansDrive
                  ? t("Pas de drive dans cette enseigne : ta liste t'accompagne en magasin.")
                  : t("Pas de drive connu pour ce magasin.")}
              </span>
            )}
            {profil.boucherie && (
              <span className="block truncate text-sm text-gris">{t("Viande chez {nom}", { nom: profil.boucherie.nom })}</span>
            )}
          </span>
          <span className="shrink-0 text-sm font-medium text-sauge underline underline-offset-4">{t("Changer")}</span>
        </Link>
      ) : (
        <Link
          href="/magasin"
          className="flex items-center justify-between gap-3 rounded-carte border border-dashed border-sauge bg-pousse-clair/50 p-4"
        >
          <span>
            <span className="block font-semibold text-sauge-fonce">{t("Choisis ton magasin")}</span>
            <span className="block text-sm text-gris">{t("Pour préparer tes courses dans un magasin près de chez toi.")}</span>
          </span>
          <span aria-hidden="true" className="text-xl text-sauge-fonce">›</span>
        </Link>
      )}

      {rayons.length === 0 && auPlacard.length > 0 ? (
        <div className="rounded-carte border border-dashed border-trait p-8 text-center">
          <p className="font-titre text-xl">{t("Tu as déjà tout ce qu'il faut !")}</p>
          <p className="mt-1 text-gris">{t("Tous les ingrédients de ta semaine sont dans ton placard.")}</p>
        </div>
      ) : rayons.length === 0 ? (
        <div className="rounded-carte border border-dashed border-trait p-8 text-center">
          <p className="font-titre text-xl">{t("Rien à acheter pour l'instant.")}</p>
          <p className="mt-1 text-gris">{t("Ajoute des recettes à ta semaine et ta liste se fera toute seule.")}</p>
          <Link
            href="/"
            className="mt-4 inline-flex min-h-12 items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
          >
            {t("Voir les recettes")}
          </Link>
        </div>
      ) : (
        <ListeCourses
          rayons={rayons}
          semaine={lundiDeLaSemaine()}
          drive={drive && drive.url ? { nom: drive.nom, url: drive.url } : null}
        />
      )}

      <MesDepenses bilan={depenses} budget={profil.budget_hebdo_euros} iaActive={iaDisponible()} />

      {auPlacard.length > 0 && (
        <section className="rounded-carte bg-creme-fonce/60 p-4">
          <h2 className="text-sm font-medium">{t("Déjà dans ton placard, pas besoin de l'acheter")}</h2>
          <p className="mt-1 text-sm text-gris">{auPlacard.map((a) => t(a.nom)).join(", ")}.</p>
          <Link href="/placard" className="mt-2 inline-flex min-h-11 items-center text-sm font-medium text-sauge underline underline-offset-4">
            {t("Gérer mon placard")}
          </Link>
        </section>
      )}
    </div>
  );
}
