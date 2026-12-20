"use client";

import { useEffect, useState } from "react";
import { formaterQuantite, type RayonCourses } from "@/lib/courses";

// Liste cochable. Les cases cochées sont gardées sur cet appareil, pour la semaine en cours.
export function ListeCourses({ rayons, semaine }: { rayons: RayonCourses[]; semaine: string }) {
  const cleStockage = `courses-cochees-${semaine}`;
  const [cochees, setCochees] = useState<Set<string>>(new Set());
  const [message, setMessage] = useState("");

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

  const total = rayons.reduce((n, r) => n + r.articles.length, 0);
  const restants = rayons.reduce((n, r) => n + r.articles.filter((a) => !cochees.has(a.cle)).length, 0);

  const texte = () =>
    rayons
      .map((r) => {
        const lignes = r.articles
          .filter((a) => !cochees.has(a.cle))
          .map((a) => `- ${a.nom}${a.quantite !== null || a.unite ? ` : ${formaterQuantite(a.quantite, a.unite)}` : ""}`);
        return lignes.length ? `${r.libelle}\n${lignes.join("\n")}` : "";
      })
      .filter(Boolean)
      .join("\n\n");

  const copier = async () => {
    try {
      await navigator.clipboard.writeText(`Liste de courses\n\n${texte()}`);
      setMessage("Liste copiée. Colle-la où tu veux (notes, message…).");
    } catch {
      setMessage("Impossible de copier. Essaie le bouton Partager.");
    }
  };

  const partager = async () => {
    try {
      await navigator.share({ title: "Liste de courses", text: `Liste de courses\n\n${texte()}` });
    } catch {
      // Partage annulé ou indisponible : rien à faire.
    }
  };

  return (
    <div className="flex flex-col gap-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="text-sm text-gris" aria-live="polite">
          {restants === 0 ? "Tout est dans le panier !" : `${restants} article${restants > 1 ? "s" : ""} sur ${total} à acheter`}
        </p>
        <div className="flex gap-2">
          <button
            type="button"
            onClick={copier}
            className="min-h-11 rounded-full border border-trait bg-carte px-4 text-sm font-medium hover:border-sauge"
          >
            Copier
          </button>
          {typeof navigator !== "undefined" && "share" in navigator && (
            <button
              type="button"
              onClick={partager}
              className="min-h-11 rounded-full bg-sauge px-4 text-sm font-medium text-white hover:bg-sauge-fonce"
            >
              Partager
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
          <h2 className="font-titre text-lg font-semibold">{r.libelle}</h2>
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
                      {a.nom}
                      {a.recettes.length > 1 && (
                        <span className="block text-xs text-gris">Pour {a.recettes.length} recettes</span>
                      )}
                    </span>
                    <span className={`shrink-0 text-sm ${coche ? "text-gris line-through" : "text-gris"}`}>
                      {formaterQuantite(a.quantite, a.unite)}
                    </span>
                  </label>
                </li>
              );
            })}
          </ul>
        </section>
      ))}
    </div>
  );
}
