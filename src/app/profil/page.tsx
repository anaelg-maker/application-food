import type { Metadata } from "next";
import Link from "next/link";
import { deconnecter, enregistrerProfil } from "@/app/compte/actions";
import { Champ, Formulaire } from "@/components/formulaire";
import { LISTE_REGIMES, REGIMES } from "@/lib/libelles";
import { profilConnecte } from "@/lib/profil";

export const metadata: Metadata = { title: "Mon profil" };

export default async function PageProfil({ searchParams }: PageProps<"/profil">) {
  const [profil, { bienvenue }] = await Promise.all([profilConnecte(), searchParams]);

  if (!profil) {
    return (
      <div className="mx-auto flex max-w-sm flex-col items-center gap-4 py-12 text-center">
        <h1 className="font-titre text-3xl font-semibold">Ton profil</h1>
        <p className="text-gris">
          Crée un compte pour voir les recettes adaptées à ton régime et à ton budget.
        </p>
        <Link
          href="/inscription"
          className="inline-flex min-h-12 w-full items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
        >
          Créer un compte
        </Link>
        <Link href="/connexion" className="min-h-11 font-medium text-sauge underline underline-offset-4">
          J&apos;ai déjà un compte
        </Link>
      </div>
    );
  }

  return (
    <div className="mx-auto flex max-w-lg flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-semibold">
          {bienvenue ? `Bienvenue${profil.prenom ? `, ${profil.prenom}` : ""} !` : "Mon profil"}
        </h1>
        <p className="mt-1 text-gris">
          {bienvenue
            ? "Deux questions et on te propose des recettes qui te ressemblent."
            : "Ces choix filtrent les recettes qu'on te propose."}
        </p>
      </div>

      <Formulaire action={enregistrerProfil} boutonTexte="Enregistrer">
        <Champ label="Prénom" name="prenom" defaultValue={profil.prenom ?? ""} maxLength={60} autoComplete="given-name" />

        <fieldset className="flex flex-col gap-3">
          <legend className="text-sm font-medium">Ton régime alimentaire</legend>
          <p className="-mt-1 text-sm text-gris">Coche tout ce qui te concerne, ou rien.</p>
          <div className="flex flex-wrap gap-2">
            {LISTE_REGIMES.map((r) => (
              <label key={r} className="cursor-pointer">
                <input
                  type="checkbox"
                  name="regimes"
                  value={r}
                  defaultChecked={profil.regimes.includes(r)}
                  className="peer sr-only"
                />
                <span className="inline-flex min-h-11 items-center rounded-full border border-trait bg-carte px-4 text-sm font-medium peer-checked:border-sauge peer-checked:bg-sauge peer-checked:text-white peer-focus-visible:outline-3 peer-focus-visible:outline-offset-2 peer-focus-visible:outline-sauge">
                  {REGIMES[r]}
                </span>
              </label>
            ))}
          </div>
          <p className="text-xs text-gris">Ces informations restent privées : personne d&apos;autre ne les voit.</p>
        </fieldset>

        <div className="grid grid-cols-2 gap-4">
          <Champ
            label="Budget courses / semaine"
            name="budget"
            type="number"
            inputMode="decimal"
            min={0}
            max={2000}
            step="1"
            placeholder="ex. 50"
            defaultValue={profil.budget_hebdo_euros ?? ""}
            aide="En euros."
          />
          <Champ
            label="Nombre de personnes"
            name="nb_personnes"
            type="number"
            inputMode="numeric"
            min={1}
            max={12}
            defaultValue={profil.nb_personnes}
            aide="À la maison."
          />
        </div>
      </Formulaire>

      <div className="flex items-center justify-between border-t border-trait pt-4 text-sm text-gris">
        <span>{profil.email}</span>
        <form action={deconnecter}>
          <button type="submit" className="min-h-11 font-medium text-terracotta underline-offset-4 hover:underline">
            Se déconnecter
          </button>
        </form>
      </div>
    </div>
  );
}
