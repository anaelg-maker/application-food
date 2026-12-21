"use client";

import { useRouter } from "next/navigation";
import { useTransition } from "react";
import { changerLangue } from "@/app/langue/actions";
import { useLangue, useT } from "@/i18n/client";
import { LANGUES } from "@/i18n/langues";

// Choix de la langue de l'appli. Le libellé reste lisible même dans une langue qu'on ne parle pas (🌐).
export function ChoixLangue() {
  const { langue } = useLangue();
  const t = useT();
  const router = useRouter();
  const [enCours, demarrer] = useTransition();

  return (
    <div className="flex items-center justify-between gap-3 rounded-carte border border-trait bg-carte p-4">
      <label htmlFor="choix-langue" className="text-sm font-medium">
        🌐 {t("Langue")}
        {t("Langue") !== "Language" && <span className="font-normal text-gris"> · Language</span>}
      </label>
      <select
        id="choix-langue"
        value={langue}
        disabled={enCours}
        onChange={(e) => {
          const choisie = e.target.value;
          demarrer(async () => {
            await changerLangue(choisie);
            router.refresh();
          });
        }}
        className="min-h-11 rounded-full border border-trait bg-carte px-4 text-base disabled:opacity-60"
      >
        {Object.entries(LANGUES).map(([code, { nom }]) => (
          <option key={code} value={code}>
            {nom}
          </option>
        ))}
      </select>
    </div>
  );
}
