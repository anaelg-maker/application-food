"use client";

import { usePathname, useRouter, useSearchParams } from "next/navigation";
import { useState, useTransition } from "react";
import { DIFFICULTES, TYPES_REPAS, libelleCuisine } from "@/lib/libelles";
import { useLangue, useT } from "@/i18n/client";
import { SAISON } from "@/lib/saison";
import { IconeLoupe } from "./icones";

type Choix = { valeur: string; libelle: string };
type Categorie = { cle: string; titre: string; choix: Choix[] };

function Puce({ actif, onClick, children }: { actif: boolean; onClick: () => void; children: React.ReactNode }) {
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

// Barre de recherche et filtres : un bouton par catégorie, qui s'ouvre sur ses choix.
// Chaque choix met à jour l'adresse de la page, ce qui permet de partager ou de garder une recherche.
export function Filtres({ origines, connecte, saison = false }: { origines: string[]; connecte: boolean; saison?: boolean }) {
  const router = useRouter();
  const chemin = usePathname();
  const params = useSearchParams();
  const [enCours, demarrer] = useTransition();
  const [ouvert, setOuvert] = useState<string | null>(null);
  const t = useT();
  const { langue } = useLangue();

  // Un 2e appui sur le choix déjà actif enlève le filtre.
  const changer = (cle: string, valeur: string | null, bascule = true) => {
    const suivants = new URLSearchParams(params);
    if (valeur === null || valeur === "" || (bascule && params.get(cle) === valeur)) suivants.delete(cle);
    else suivants.set(cle, valeur);
    const requete = suivants.toString();
    demarrer(() => router.replace(requete ? `${chemin}?${requete}` : chemin, { scroll: false }));
  };

  const categories: Categorie[] = [
    {
      cle: "repas",
      titre: t("Repas"),
      choix: Object.entries(TYPES_REPAS).map(([valeur, libelle]) => ({ valeur, libelle: t(libelle) })),
    },
    {
      cle: "temps",
      titre: t("Temps"),
      choix: [
        ...[15, 30, 45].map((n) => ({ valeur: String(n), libelle: t("{n} min max", { n }) })),
        { valeur: "60plus", libelle: t("1 h et plus") },
      ],
    },
    {
      cle: "difficulte",
      titre: t("Difficulté"),
      choix: Object.entries(DIFFICULTES).map(([valeur, libelle]) => ({ valeur, libelle: t(libelle) })),
    },
    {
      cle: "origine",
      titre: t("Cuisine"),
      choix: origines
        .map((o) => ({ valeur: o, libelle: libelleCuisine(o, t, langue) }))
        .sort((a, b) => a.libelle.localeCompare(b.libelle)),
    },
  ];

  const nbFiltres = ["repas", "temps", "difficulte", "origine", "favoris", "saison"].filter((c) => params.has(c)).length;
  const categorieOuverte = categories.find((c) => c.cle === ouvert);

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
          {t("Rechercher une recette")}
        </label>
        <span className="pointer-events-none absolute inset-y-0 left-4 flex items-center text-gris">
          <IconeLoupe />
        </span>
        <input
          id="recherche"
          name="q"
          type="search"
          defaultValue={params.get("q") ?? ""}
          placeholder={t("Pâtes, poulet, lentilles…")}
          className="h-12 w-full rounded-full border border-trait bg-carte pr-4 pl-12 text-base placeholder:text-gris focus:border-sauge"
          onChange={(e) => e.currentTarget.value === "" && params.has("q") && changer("q", null)}
        />
      </form>

      <div className="flex flex-wrap gap-2" role="group" aria-label={t("Filtres")}>
        {saison && (
          <button
            type="button"
            aria-pressed={params.get("saison") === SAISON.cle}
            onClick={() => changer("saison", SAISON.cle)}
            className={`min-h-11 shrink-0 rounded-full border px-4 text-sm font-semibold transition ${
              params.get("saison") === SAISON.cle
                ? "border-[#a4161a] bg-[#a4161a] text-white"
                : "border-[#a4161a]/40 bg-[#fff1f0] text-[#a4161a] hover:border-[#a4161a]"
            }`}
          >
            {t(SAISON.puce)}
          </button>
        )}
        {connecte && (
          <Puce actif={params.get("favoris") === "1"} onClick={() => changer("favoris", "1")}>
            {t("♥ Favoris")}
          </Puce>
        )}
        {categories.map((c) => {
          const actif = c.choix.find((x) => x.valeur === params.get(c.cle));
          const estOuvert = ouvert === c.cle;
          return (
            <button
              key={c.cle}
              type="button"
              aria-expanded={estOuvert}
              aria-controls="filtres-choix"
              onClick={() => setOuvert(estOuvert ? null : c.cle)}
              className={`inline-flex min-h-11 shrink-0 items-center gap-1.5 rounded-full border px-4 text-sm font-medium transition ${
                actif
                  ? "border-sauge bg-sauge text-white"
                  : estOuvert
                    ? "border-encre bg-carte text-encre"
                    : "border-trait bg-carte text-encre hover:border-sauge"
              }`}
            >
              {actif ? actif.libelle : c.titre}
              <span aria-hidden="true" className={`text-xs transition ${estOuvert ? "rotate-180" : ""}`}>
                ▾
              </span>
            </button>
          );
        })}
        {nbFiltres > 0 && (
          <button
            type="button"
            onClick={() => {
              setOuvert(null);
              const q = params.get("q");
              demarrer(() => router.replace(q ? `${chemin}?q=${encodeURIComponent(q)}` : chemin, { scroll: false }));
            }}
            className="min-h-11 shrink-0 rounded-full px-3 text-sm font-medium text-terracotta underline-offset-4 hover:underline"
          >
            {t("Tout effacer")}
          </button>
        )}
        {enCours && (
          <span role="status" className="inline-flex min-h-11 shrink-0 items-center px-2 text-sm text-gris">
            {t("Un instant…")}
          </span>
        )}
      </div>

      {categorieOuverte && (
        <div id="filtres-choix" className="flex flex-col gap-3 rounded-carte border border-trait bg-carte p-4 shadow-sm">
          <div className="flex items-center justify-between">
            <p className="font-titre font-extrabold">{categorieOuverte.titre}</p>
            {params.has(categorieOuverte.cle) && (
              <button
                type="button"
                onClick={() => {
                  changer(categorieOuverte.cle, null);
                  setOuvert(null);
                }}
                className="min-h-9 text-sm font-medium text-terracotta underline-offset-4 hover:underline"
              >
                {t("Enlever")}
              </button>
            )}
          </div>
          <div className="flex flex-wrap gap-2">
            {categorieOuverte.choix.map((x) => (
              <Puce
                key={x.valeur}
                actif={params.get(categorieOuverte.cle) === x.valeur}
                onClick={() => {
                  changer(categorieOuverte.cle, x.valeur);
                  setOuvert(null);
                }}
              >
                {x.libelle}
              </Puce>
            ))}
          </div>
        </div>
      )}
    </div>
  );
}
