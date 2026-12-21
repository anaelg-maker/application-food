import Link from "next/link";
import { DIFFICULTES, formaterDuree, libelleOrigine } from "@/lib/libelles";
import type { NoteMoyenne } from "@/lib/avis";
import type { Recette } from "@/lib/recettes";
import { localeDe, type Langue, type Traducteur } from "@/i18n/langues";
import { IconeCoeur, IconeEtoile, IconeHorloge, IconeToque } from "./icones";

// Teinte de fond selon l'origine, en attendant les vraies photos.
const TEINTES = ["bg-sauge-clair", "bg-terracotta-clair", "bg-creme-fonce"];
const teinte = (texte: string) =>
  TEINTES[[...texte].reduce((somme, c) => somme + c.charCodeAt(0), 0) % TEINTES.length];

export function CarteRecette({
  recette,
  note,
  favori = false,
  t,
  langue,
}: {
  recette: Recette;
  note?: NoteMoyenne;
  favori?: boolean;
  t: Traducteur;
  langue: Langue;
}) {
  const locale = localeDe(langue);
  return (
    <Link
      href={`/recettes/${recette.slug}`}
      className="group flex w-full flex-col overflow-hidden rounded-carte border border-trait bg-carte transition hover:-translate-y-0.5 hover:shadow-md"
    >
      <div className={`relative flex aspect-[16/9] items-end p-4 ${teinte(recette.origine)}`}>
        {recette.image_url ? (
          // eslint-disable-next-line @next/next/no-img-element
          <img src={recette.image_url} alt="" loading="lazy" decoding="async" className="absolute inset-0 size-full object-cover" />
        ) : (
          <span className="rounded-full bg-carte/80 px-3 py-1 text-xs font-medium text-encre">
            {t(libelleOrigine(recette.origine))}
          </span>
        )}
        {favori && (
          <span className="absolute top-3 right-3 flex size-9 items-center justify-center rounded-full bg-carte/90 text-terracotta">
            <IconeCoeur plein />
            <span className="sr-only">{t("Dans tes favoris")}</span>
          </span>
        )}
      </div>
      <div className="flex flex-1 flex-col gap-2 p-4">
        <h2 className="font-titre text-lg leading-snug font-extrabold group-hover:text-sauge-fonce">
          {recette.titre}
        </h2>
        <ul className="mt-auto flex flex-wrap gap-x-4 gap-y-1 text-sm text-gris">
          <li className="inline-flex items-center gap-1">
            <IconeHorloge />
            {formaterDuree(recette.temps_total_min)}
          </li>
          <li className="inline-flex items-center gap-1">
            <IconeToque />
            {t(DIFFICULTES[recette.difficulte])}
          </li>
          {recette.kcal_par_portion != null &&
            (recette.regimes.includes("prise_de_masse") || recette.regimes.includes("leger")) && (
              <li>
                {recette.kcal_par_portion} kcal
                {recette.proteines_g != null && ` · ${t("{n} g prot.", { n: recette.proteines_g.toLocaleString(locale) })}`}
              </li>
            )}
          {note && (
            <li className="inline-flex items-center gap-1 font-medium text-terracotta">
              <IconeEtoile plein className="size-4" />
              {note.moyenne.toLocaleString(locale)} <span className="font-normal text-gris">({note.nombre})</span>
            </li>
          )}
        </ul>
      </div>
    </Link>
  );
}
