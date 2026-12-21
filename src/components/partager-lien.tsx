"use client";

import { useState } from "react";
import { useT } from "@/i18n/client";

// Partage (téléphone) ou copie (ordinateur) de l'adresse de la page.
export function PartagerLien({ titre }: { titre: string }) {
  const t = useT();
  const [copie, setCopie] = useState(false);

  const partager = async () => {
    const url = window.location.href.split("?")[0];
    if (navigator.share) {
      try {
        await navigator.share({ title: titre, url });
        return;
      } catch {
        // Partage annulé : on copie à la place.
      }
    }
    try {
      await navigator.clipboard.writeText(url);
      setCopie(true);
      setTimeout(() => setCopie(false), 2500);
    } catch {
      // Copie impossible : rien à faire.
    }
  };

  return (
    <button
      type="button"
      onClick={partager}
      className="inline-flex min-h-12 items-center justify-center rounded-full border-2 border-encre/15 bg-carte px-6 font-semibold text-encre hover:border-encre/30"
    >
      {copie ? t("Lien copié !") : t("Partager cette page")}
    </button>
  );
}
