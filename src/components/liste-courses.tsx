"use client";

import { useEffect, useState, useTransition } from "react";
import { rangerAuPlacard } from "@/app/placard/actions";
import { formaterQuantite, type RayonCourses } from "@/lib/courses";
import { AFFILIATION_ACTIVE } from "@/lib/legal";
import { useLangue, useT } from "@/i18n/client";

// Liste cochable. Les cases cochées sont gardées sur cet appareil, pour la semaine en cours.
export function ListeCourses({
  rayons,
  semaine,
  drive = null,
}: {
  rayons: RayonCourses[];
  semaine: string;
  drive?: { nom: string; url: string } | null;
}) {
  const cleStockage = `courses-cochees-${semaine}`;
  const [cochees, setCochees] = useState<Set<string>>(new Set());
  const [message, setMessage] = useState("");
  const [rangementEnCours, demarrerRangement] = useTransition();
  const t = useT();
  const { locale } = useLangue();
  const quantite = (q: number | null, u: string | null) => formaterQuantite(q, u, t, locale);

  useEffect(() => {
    try {
      const sauvegarde = localStorage.getItem(cleStockage);
      // eslint-disable-next-line react-hooks/set-state-in-effect -- lecture unique au chargement
      if (sauvegarde) setCochees(new Set(JSON.parse(sauvegarde)));
    } catch {
      // Stockage indisponible : la liste marche quand même, sans mémoire.
    }
  }, [cleStockage]);

  const basculer = (cle: string) => {
    setCochees((avant) => {
      const apres = new Set(avant);
      if (apres.has(cle)) apres.delete(cle);
      else apres.add(cle);
      try {
        localStorage.setItem(cleStockage, JSON.stringify([...apres]));
      } catch {}
      return apres;
    });
  };

  // Seule l'épicerie se garde : le frais sera mangé dans la semaine.
  const aRanger = rayons
    .filter((r) => r.rayon === "epicerie")
    .flatMap((r) => r.articles)
    .filter((a) => cochees.has(a.cle));

  const ranger = () =>
    demarrerRangement(async () => {
      const n = await rangerAuPlacard(aRanger.map((a) => ({ nom: a.nom, quantite: a.quantite, unite: a.unite })));
      setMessage(
        n > 0
          ? n > 1
            ? t("{n} articles d'épicerie rangés dans ton placard.", { n })
            : t("{n} article d'épicerie rangé dans ton placard.", { n })
          : t("Ces articles étaient déjà dans ton placard."),
      );
    });

  const total = rayons.reduce((n, r) => n + r.articles.length, 0);
  const restants = rayons.reduce((n, r) => n + r.articles.filter((a) => !cochees.has(a.cle)).length, 0);

  const texte = () =>
    rayons
      .map((r) => {
        const lignes = r.articles
          .filter((a) => !cochees.has(a.cle))
          .map((a) => `- ${t(a.nom)}${a.quantite !== null || a.unite ? ` : ${quantite(a.quantite, a.unite)}` : ""}`);
        return lignes.length ? `${r.libelle}\n${lignes.join("\n")}` : "";
      })
      .filter(Boolean)
      .join("\n\n");

  const copier = async () => {
    try {
      await navigator.clipboard.writeText(`${t("Liste de courses")}\n\n${texte()}`);
      setMessage(t("Liste copiée. Colle-la où tu veux (notes, message…)."));
    } catch {
      setMessage(t("Impossible de copier. Essaie le bouton Partager."));
    }
  };

  const partager = async () => {
    try {
      await navigator.share({ title: t("Liste de courses"), text: `${t("Liste de courses")}\n\n${texte()}` });
    } catch {
      // Partage annulé ou indisponible : rien à faire.
    }
  };

  // Ouvre le drive dans un nouvel onglet, avec la liste déjà copiée pour la coller dans sa recherche.
  const ouvrirDrive = () => {
    if (!drive) return;
    const onglet = window.open(drive.url, "_blank", "noopener");
    navigator.clipboard
      ?.writeText(`${t("Liste de courses")}\n\n${texte()}`)
      .then(() => setMessage(t("Liste copiée. Retrouve-la dans ton presse-papiers sur {drive}.", { drive: drive.nom })))
      .catch(() => {});
    if (!onglet) window.location.href = drive.url;
  };

  return (
    <div className="flex flex-col gap-6">
      {drive && (
        <div className="flex flex-col gap-2 rounded-carte border border-sauge bg-pousse-clair/50 p-4">
          <button
            type="button"
            onClick={ouvrirDrive}
            className="min-h-12 rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
          >
            {t("Commander sur {drive} ↗", { drive: drive.nom })}
          </button>
          <p className="text-center text-xs text-gris">
            {t("Ta liste est copiée en même temps. Le panier rempli automatiquement arrivera plus tard.")}
          </p>
          {AFFILIATION_ACTIVE && (
            <p className="text-center text-xs text-gris">
              {t("Yummizy peut toucher une petite commission sur ta commande, sans aucun surcoût pour toi.")}
            </p>
          )}
        </div>
      )}
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="text-sm text-gris" aria-live="polite">
          {restants === 0
            ? t("Tout est dans le panier !")
            : restants > 1
              ? t("{n} articles sur {total} à acheter", { n: restants, total })
              : t("{n} article sur {total} à acheter", { n: restants, total })}
        </p>
        <div className="flex gap-2">
          <button
            type="button"
            onClick={copier}
            className="min-h-11 rounded-full border border-trait bg-carte px-4 text-sm font-medium hover:border-sauge"
          >
            {t("Copier")}
          </button>
          {typeof navigator !== "undefined" && "share" in navigator && (
            <button
              type="button"
              onClick={partager}
              className="min-h-11 rounded-full bg-sauge px-4 text-sm font-medium text-white hover:bg-sauge-fonce"
            >
              {t("Partager")}
            </button>
          )}
        </div>
      </div>
      {message && (
        <p role="status" className="-mt-3 text-sm text-sauge-fonce">
          {message}
        </p>
      )}

      {rayons.map((r) => (
        <section key={r.rayon} className="rounded-carte border border-trait bg-carte p-4">
          <h2 className="font-titre text-lg font-extrabold">{r.libelle}</h2>
          <ul className="mt-2 divide-y divide-trait">
            {r.articles.map((a) => {
              const coche = cochees.has(a.cle);
              return (
                <li key={a.cle}>
                  <label className="flex min-h-12 cursor-pointer items-center gap-3 py-2">
                    <input
                      type="checkbox"
                      checked={coche}
                      onChange={() => basculer(a.cle)}
                      className="size-5 shrink-0 accent-sauge"
                    />
                    <span className={`flex-1 ${coche ? "text-gris line-through" : ""}`}>
                      {t(a.nom)}
                      {a.recettes.length > 1 && (
                        <span className="block text-xs text-gris">{t("Pour {n} recettes", { n: a.recettes.length })}</span>
                      )}
                      {a.dejaAuPlacard && (
                        <span className="block text-xs text-sauge-fonce">
                          {t("Tu en as déjà {quantite} au placard", { quantite: a.dejaAuPlacard })}
                        </span>
                      )}
                    </span>
                    <span className={`shrink-0 text-sm ${coche ? "text-gris line-through" : "text-gris"}`}>
                      {quantite(a.quantite, a.unite)}
                    </span>
                  </label>
                </li>
              );
            })}
          </ul>
        </section>
      ))}

      <div className="flex flex-col items-center gap-2 text-center">
        <button
          type="button"
          onClick={ranger}
          disabled={aRanger.length === 0 || rangementEnCours}
          className="min-h-12 w-full rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce disabled:opacity-50 sm:w-auto"
        >
          {rangementEnCours ? t("Rangement…") : t("J'ai fait mes courses")}
        </button>
        <p className="text-sm text-gris">
          {aRanger.length > 0
            ? aRanger.length > 1
              ? t("Range au placard {n} articles d'épicerie cochés. Le frais n'y va pas : il sera mangé dans la semaine.", { n: aRanger.length })
              : t("Range au placard {n} article d'épicerie coché. Le frais n'y va pas : il sera mangé dans la semaine.", { n: aRanger.length })
            : t("Coche ce que tu as acheté : l'épicerie (riz, épices, conserves…) ira dans ton placard.")}
        </p>
      </div>
    </div>
  );
}
