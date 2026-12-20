"use client";

import { usePathname, useRouter, useSearchParams } from "next/navigation";
import { useTransition } from "react";
import { DIFFICULTES, TYPES_REPAS, libelleOrigine } from "@/lib/libelles";
import { IconeLoupe } from "./icones";

const TEMPS = [15, 30, 45];

function Puce({
  actif,
  onClick,
  children,
}: {
  actif: boolean;
  onClick: () => void;
  children: React.ReactNode;
}) {
  return (
    <button
      type="button"
      aria-pressed={actif}
      onClick={onClick}
      className={`min-h-11 shrink-0 rounded-full border px-4 text-sm font-medium transition ${
        actif ? "border-sauge bg-sauge text-white" : "border-trait bg-carte text-encre hover:border-sauge"
      }`}
    >
      {children}
    </button>
  );
}

// Barre de recherche et filtres. Chaque choix met à jour l'adresse de la page,
// ce qui permet de partager ou de garder une recherche.
export function Filtres({ origines, connecte }: { origines: string[]; connecte: boolean }) {
  const router = useRouter();
  const chemin = usePathname();
  const params = useSearchParams();
  const [enCours, demarrer] = useTransition();

  // bascule = true pour les puces : un 2e appui enlève le filtre.
  const changer = (cle: string, valeur: string | null, bascule = true) => {
    const suivants = new URLSearchParams(params);
    if (valeur === null || valeur === "" || (bascule && params.get(cle) === valeur)) suivants.delete(cle);
    else suivants.set(cle, valeur);
    const requete = suivants.toString();
    demarrer(() => router.replace(requete ? `${chemin}?${requete}` : chemin, { scroll: false }));
  };

  const nbFiltres = ["repas", "temps", "difficulte", "origine", "favoris"].filter((c) => params.has(c)).length;

  return (
    <div className="flex flex-col gap-3" aria-busy={enCours}>
      <form
        role="search"
        onSubmit={(e) => {
          e.preventDefault();
          changer("q", new FormData(e.currentTarget).get("q")?.toString().trim() ?? "", false);
        }}
        className="relative"
      >
        <label htmlFor="recherche" className="sr-only">
          Rechercher une recette
        </label>
        <span className="pointer-events-none absolute inset-y-0 left-4 flex items-center text-gris">
          <IconeLoupe />
        </span>
        <input
          id="recherche"
          name="q"
          type="search"
          defaultValue={params.get("q") ?? ""}
          placeholder="Pâtes, poulet, lentilles…"
          className="h-12 w-full rounded-full border border-trait bg-carte pr-4 pl-12 text-base placeholder:text-gris focus:border-sauge"
          onChange={(e) => e.currentTarget.value === "" && params.has("q") && changer("q", null)}
        />
      </form>

      <div className="-mx-4 flex gap-2 overflow-x-auto px-4 pb-1" role="group" aria-label="Type de repas">
        {connecte && (
          <Puce actif={params.get("favoris") === "1"} onClick={() => changer("favoris", "1")}>
            ♥ Mes favoris
          </Puce>
        )}
        {Object.entries(TYPES_REPAS).map(([cle, libelle]) => (
          <Puce key={cle} actif={params.get("repas") === cle} onClick={() => changer("repas", cle)}>
            {libelle}
          </Puce>
        ))}
      </div>

      <div className="-mx-4 flex gap-2 overflow-x-auto px-4 pb-1">
        {TEMPS.map((t) => (
          <Puce key={t} actif={params.get("temps") === String(t)} onClick={() => changer("temps", String(t))}>
            {t} min max
          </Puce>
        ))}
        {Object.entries(DIFFICULTES).map(([cle, libelle]) => (
          <Puce key={cle} actif={params.get("difficulte") === cle} onClick={() => changer("difficulte", cle)}>
            {libelle}
          </Puce>
        ))}
        <label className="sr-only" htmlFor="origine">
          Origine de la cuisine
        </label>
        <select
          id="origine"
          value={params.get("origine") ?? ""}
          onChange={(e) => changer("origine", e.target.value)}
          className={`min-h-11 shrink-0 rounded-full border px-4 text-sm font-medium ${
            params.has("origine") ? "border-sauge bg-sauge text-white" : "border-trait bg-carte"
          }`}
        >
          <option value="">Toutes les cuisines</option>
          {origines.map((o) => (
            <option key={o} value={o}>
              Cuisine {libelleOrigine(o).toLowerCase()}
            </option>
          ))}
        </select>
        {enCours && (
          <span role="status" className="inline-flex min-h-11 shrink-0 items-center px-2 text-sm text-gris">
            Un instant…
          </span>
        )}
        {nbFiltres > 0 && (
          <button
            type="button"
            onClick={() => {
              const q = params.get("q");
              demarrer(() => router.replace(q ? `${chemin}?q=${encodeURIComponent(q)}` : chemin, { scroll: false }));
            }}
            className="min-h-11 shrink-0 rounded-full px-4 text-sm font-medium text-terracotta underline-offset-4 hover:underline"
          >
            Tout effacer
          </button>
        )}
      </div>
    </div>
  );
}
