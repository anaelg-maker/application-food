"use client";

import { useEffect, useState } from "react";
import { useT } from "@/i18n/client";

const CLE = "yummizy-accord-ia";

// Accord donné une fois avant d'envoyer une photo ou un lien à notre fournisseur d'IA
// (règle Apple 5.1.2(i) et RGPD) : gardé sur l'appareil, on peut le retirer en décochant.
export function useAccordIA() {
  const [accord, setAccord] = useState(false);
  useEffect(() => {
    try {
      setAccord(localStorage.getItem(CLE) === "1");
    } catch {}
  }, []);
  const changer = (oui: boolean) => {
    setAccord(oui);
    try {
      if (oui) localStorage.setItem(CLE, "1");
      else localStorage.removeItem(CLE);
    } catch {}
  };
  return [accord, changer] as const;
}

export function CaseAccordIA({ accord, onChange }: { accord: boolean; onChange: (oui: boolean) => void }) {
  const t = useT();
  return (
    <label className="flex cursor-pointer items-start gap-3 rounded-xl border-2 border-sauge/40 bg-carte p-3 text-sm has-[:checked]:border-pousse has-[:checked]:bg-pousse-clair">
      <input
        type="checkbox"
        checked={accord}
        onChange={(e) => onChange(e.currentTarget.checked)}
        className="mt-0.5 size-5 shrink-0 accent-sauge"
      />
      <span>
        {t(
          "J'accepte que ma photo ou mon lien soit envoyé à Anthropic (Claude), notre fournisseur d'IA, seulement pour être lu. La photo n'est pas gardée et ne sert pas à entraîner l'IA.",
        )}
      </span>
    </label>
  );
}
