import type { Metadata } from "next";
import Link from "next/link";
import { ListeCourses } from "@/components/liste-courses";
import { listeDeCourses } from "@/lib/courses";
import { profilConnecte } from "@/lib/profil";
import { lundiDeLaSemaine, maSemaine } from "@/lib/semaine";
import { supabaseEstConfigure } from "@/lib/supabase/config";

export const metadata: Metadata = { title: "Mes courses" };

export default async function PageCourses() {
  const profil = await profilConnecte();

  if (!profil) {
    return (
      <div className="mx-auto flex max-w-sm flex-col items-center gap-4 py-12 text-center">
        <h1 className="font-titre text-3xl font-semibold">Mes courses</h1>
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

  const semaine = await maSemaine(profil.id);
  const rayons = listeDeCourses(semaine);

  return (
    <div className="mx-auto flex max-w-2xl flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-semibold">Mes courses</h1>
        <p className="mt-1 text-gris">
          {semaine.length > 0
            ? `Pour ${semaine.length} recette${semaine.length > 1 ? "s" : ""} de ta semaine.`
            : "Ta liste se remplit avec les recettes de ta semaine."}
        </p>
      </div>

      {rayons.length === 0 ? (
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
        <ListeCourses rayons={rayons} semaine={lundiDeLaSemaine()} />
      )}
    </div>
  );
}
