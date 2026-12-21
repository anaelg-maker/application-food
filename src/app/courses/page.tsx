import type { Metadata } from "next";
import Link from "next/link";
import { ListeCourses } from "@/components/liste-courses";
import { listeDeCourses } from "@/lib/courses";
import { driveDuMagasin } from "@/lib/drives";
import { monPlacard } from "@/lib/placard";
import { profilConnecte } from "@/lib/profil";
import { lundiDeLaSemaine, maSemaine } from "@/lib/semaine";
import { supabaseEstConfigure } from "@/lib/supabase/config";

// Page propre à chaque personne : toujours calculée à la demande.
export const dynamic = "force-dynamic";

export const metadata: Metadata = { title: "Mes courses" };

export default async function PageCourses() {
  const profil = await profilConnecte();

  if (!profil) {
    return (
      <div className="mx-auto flex max-w-sm flex-col items-center gap-4 py-12 text-center">
        <h1 className="font-titre text-3xl font-extrabold">Mes courses</h1>
        <p className="text-gris">
          {supabaseEstConfigure
            ? "Crée un compte : ta liste de courses se fera toute seule à partir de tes recettes de la semaine."
            : "Mode démo : la liste de courses sera disponible dès que Supabase sera branché."}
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

  const [semaine, placard] = await Promise.all([maSemaine(profil.id), monPlacard(profil.id)]);
  const liste = listeDeCourses(semaine, placard);
  const auPlacard = liste.auPlacard;
  const drive = profil.magasin ? driveDuMagasin(profil.magasin) : null;
  // Avec une boucherie halal ou casher choisie, la viande s'achète là-bas.
  const rayons = liste.rayons.map((r) =>
    r.rayon === "boucherie" && profil.boucherie ? { ...r, libelle: `Boucherie, chez ${profil.boucherie.nom}` } : r,
  );

  return (
    <div className="mx-auto flex max-w-2xl flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-extrabold">Mes courses</h1>
        <p className="mt-1 text-gris">
          {semaine.length > 0
            ? `Pour ${semaine.length} recette${semaine.length > 1 ? "s" : ""} de ta semaine.`
            : "Ta liste se remplit avec les recettes de ta semaine."}
        </p>
      </div>

      {profil.magasin ? (
        <Link
          href="/magasin"
          className="flex items-center justify-between gap-3 rounded-carte border border-trait bg-carte p-4 hover:border-sauge"
        >
          <span className="min-w-0">
            <span className="block text-sm text-gris">Tes courses chez</span>
            <span className="block truncate font-semibold">{profil.magasin.nom}</span>
            {drive && !drive.url && (
              <span className="block text-sm text-gris">
                {"sansDrive" in drive && drive.sansDrive ? "Pas de drive dans cette enseigne : ta liste t'accompagne en magasin." : "Pas de drive connu pour ce magasin."}
              </span>
            )}
            {profil.boucherie && (
              <span className="block truncate text-sm text-gris">Viande chez {profil.boucherie.nom}</span>
            )}
          </span>
          <span className="shrink-0 text-sm font-medium text-sauge underline underline-offset-4">Changer</span>
        </Link>
      ) : (
        <Link
          href="/magasin"
          className="flex items-center justify-between gap-3 rounded-carte border border-dashed border-sauge bg-pousse-clair/50 p-4"
        >
          <span>
            <span className="block font-semibold text-sauge-fonce">Choisis ton magasin</span>
            <span className="block text-sm text-gris">Pour préparer tes courses dans un magasin près de chez toi.</span>
          </span>
          <span aria-hidden="true" className="text-xl text-sauge-fonce">›</span>
        </Link>
      )}

      {rayons.length === 0 && auPlacard.length > 0 ? (
        <div className="rounded-carte border border-dashed border-trait p-8 text-center">
          <p className="font-titre text-xl">Tu as déjà tout ce qu&apos;il faut !</p>
          <p className="mt-1 text-gris">Tous les ingrédients de ta semaine sont dans ton placard.</p>
        </div>
      ) : rayons.length === 0 ? (
        <div className="rounded-carte border border-dashed border-trait p-8 text-center">
          <p className="font-titre text-xl">Rien à acheter pour l&apos;instant.</p>
          <p className="mt-1 text-gris">Ajoute des recettes à ta semaine et ta liste se fera toute seule.</p>
          <Link
            href="/"
            className="mt-4 inline-flex min-h-12 items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
          >
            Voir les recettes
          </Link>
        </div>
      ) : (
        <ListeCourses
          rayons={rayons}
          semaine={lundiDeLaSemaine()}
          drive={drive && drive.url ? { nom: drive.nom, url: drive.url } : null}
        />
      )}

      {auPlacard.length > 0 && (
        <section className="rounded-carte bg-creme-fonce/60 p-4">
          <h2 className="text-sm font-medium">Déjà dans ton placard, pas besoin de l&apos;acheter</h2>
          <p className="mt-1 text-sm text-gris">{auPlacard.map((a) => a.nom).join(", ")}.</p>
          <Link href="/placard" className="mt-2 inline-flex min-h-11 items-center text-sm font-medium text-sauge underline underline-offset-4">
            Gérer mon placard
          </Link>
        </section>
      )}
    </div>
  );
}
