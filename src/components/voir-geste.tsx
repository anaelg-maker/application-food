"use client";

import { useState } from "react";
import type { Geste } from "@/lib/gestes";
import { useLangue, useT } from "@/i18n/client";

// Bouton « Voir le geste » sous une étape : ouvre les conseils et la vidéo sur place.
// La vidéo n'est chargée qu'à l'ouverture (rien n'est demandé à YouTube avant).
export function VoirGeste({ geste }: { geste: Pick<Geste, "id" | "titre" | "conseils" | "youtube" | "auteur" | "fichier"> }) {
  const [ouvert, setOuvert] = useState(false);
  const t = useT();
  const { langue } = useLangue();
  return (
    <div className="mt-2">
      <button
        type="button"
        onClick={() => setOuvert((o) => !o)}
        aria-expanded={ouvert}
        className="inline-flex min-h-9 items-center gap-2 rounded-full bg-sauge-clair px-4 text-sm font-semibold text-sauge-fonce hover:bg-trait"
      >
        <span aria-hidden>{ouvert ? "▾" : "▸"}</span>
        {ouvert
          ? t("Masquer le geste")
          : t("Voir le geste : {geste}", { geste: langue === "de" ? geste.titre : geste.titre.toLowerCase() })}
      </button>
      {ouvert && (
        <div className="mt-3 rounded-carte border border-trait bg-carte p-4">
          {geste.fichier ? (
            <video
              src={geste.fichier}
              controls
              autoPlay
              muted
              loop
              playsInline
              className="mb-3 aspect-video w-full rounded-xl bg-black"
            />
          ) : geste.youtube ? (
            <iframe
              src={`https://www.youtube-nocookie.com/embed/${geste.youtube}?rel=0&playsinline=1`}
              title={geste.titre}
              allow="encrypted-media; picture-in-picture; fullscreen"
              className="aspect-video w-full rounded-xl bg-black"
            />
          ) : null}
          {geste.youtube && (
            <p className="mt-1.5 mb-3 text-xs text-gris">
              {geste.auteur ? t("Vidéo de {auteur}, sur", { auteur: geste.auteur }) : t("Vidéo de son auteur, sur")}{" "}
              <a
                href={`https://www.youtube.com/watch?v=${geste.youtube}`}
                target="_blank"
                rel="noopener noreferrer"
                className="underline"
              >
                YouTube
              </a>
            </p>
          )}
          <ul className="flex list-disc flex-col gap-1.5 pl-5 text-sm">
            {geste.conseils.map((c) => (
              <li key={c}>{c}</li>
            ))}
          </ul>
        </div>
      )}
    </div>
  );
}
