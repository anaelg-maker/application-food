"use client";

import { useActionState, useRef, useState } from "react";
import { importerRecette, type EtatImport } from "@/app/mes-recettes/actions";
import { useT } from "@/i18n/client";
import { CaseAccordIA, useAccordIA } from "@/components/accord-ia";

// Réduit la photo dans le navigateur (1600 px, JPEG) : envoi plus rapide et moins cher.
export async function reduirePhoto(fichier: File): Promise<File> {
  try {
    const image = await createImageBitmap(fichier);
    const echelle = Math.min(1, 1600 / Math.max(image.width, image.height));
    const toile = document.createElement("canvas");
    toile.width = Math.round(image.width * echelle);
    toile.height = Math.round(image.height * echelle);
    toile.getContext("2d")?.drawImage(image, 0, 0, toile.width, toile.height);
    const blob = await new Promise<Blob | null>((ok) => toile.toBlob(ok, "image/jpeg", 0.85));
    return blob ? new File([blob], "recette.jpg", { type: "image/jpeg" }) : fichier;
  } catch {
    return fichier;
  }
}

export function ImportRecette({ actif }: { actif: boolean }) {
  const [etat, envoyer, enCours] = useActionState<EtatImport, FormData>(importerRecette, {});
  const [nomPhoto, setNomPhoto] = useState<string | null>(null);
  const photoReduite = useRef<File | null>(null);
  const [accordIA, setAccordIA] = useAccordIA();
  const t = useT();

  return (
    <form
      action={(form) => {
        form.delete("photo-brute");
        if (photoReduite.current) form.set("photo", photoReduite.current);
        return envoyer(form);
      }}
      className="flex flex-col gap-3 rounded-carte border border-trait bg-carte p-4"
    >
      <label htmlFor="lien" className="font-semibold">
        {t("Colle le lien d'une recette")}
      </label>
      <input
        id="lien"
        name="lien"
        type="url"
        inputMode="url"
        placeholder={t("https://www.tiktok.com/… ou un site de recettes")}
        disabled={!actif || enCours}
        className="h-12 rounded-full border border-trait bg-creme px-5 text-base placeholder:text-gris focus:border-sauge"
      />
      <div className="flex items-center gap-3 text-sm text-gris" aria-hidden="true">
        <span className="h-px flex-1 bg-trait" /> {t("ou")} <span className="h-px flex-1 bg-trait" />
      </div>
      <label className="flex min-h-12 cursor-pointer items-center justify-center rounded-full border border-dashed border-sauge px-5 text-center font-medium text-sauge-fonce hover:bg-sauge-clair">
        {nomPhoto ? t("Photo : {nom}", { nom: nomPhoto }) : t("Prendre ou choisir une photo")}
        <input
          type="file"
          name="photo-brute"
          accept="image/*"
          disabled={!actif || enCours}
          className="sr-only"
          onChange={async (e) => {
            const f = e.currentTarget.files?.[0];
            if (!f) return;
            setNomPhoto(f.name);
            photoReduite.current = await reduirePhoto(f);
          }}
        />
      </label>
      {actif && <CaseAccordIA accord={accordIA} onChange={setAccordIA} />}
      <button
        type="submit"
        disabled={!actif || enCours || !accordIA}
        className="min-h-12 rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce disabled:opacity-60"
      >
        {enCours ? t("L'IA lit ta recette… (environ 20 s)") : t("Ajouter à mes recettes")}
      </button>
      {etat.erreur && (
        <p role="alert" className="rounded-xl bg-terracotta-clair px-4 py-3 text-sm text-terracotta">
          {t(etat.erreur)}
        </p>
      )}
      <p className="text-xs text-gris">
        {actif
          ? t("Seuls les ingrédients et les étapes sont repris, réécrits par l'IA. La recette reste visible par toi seul.")
          : t("Bientôt disponible : l'ajout par lien ou photo est en cours d'activation.")}
      </p>
    </form>
  );
}
