"use client";

import Link from "next/link";
import { useActionState, useEffect, useRef, useState } from "react";
import { enregistrerParcours, type EtatFormulaire } from "@/app/compte/actions";
import { ALLERGENES, LISTE_ALLERGENES } from "@/lib/allergenes";
import { OBJECTIFS, ORIGINES, REGIMES, RESTRICTIONS } from "@/lib/libelles";
import type { Profil } from "@/lib/profil";
import { useT } from "@/i18n/client";
import { insecable } from "@/lib/typo";
import { CaseAccord } from "@/components/case-accord";

const PUCE =
  "inline-flex min-h-11 items-center rounded-full border border-trait bg-carte px-4 text-sm font-medium peer-checked:border-sauge peer-checked:bg-sauge peer-checked:text-white peer-focus-visible:outline-3 peer-focus-visible:outline-offset-2 peer-focus-visible:outline-sauge";

function Puce({ name, value, libelle, type = "checkbox", coche = false }: { name: string; value: string; libelle: React.ReactNode; type?: "checkbox" | "radio"; coche?: boolean }) {
  return (
    <label className="cursor-pointer">
      <input type={type} name={name} value={value} defaultChecked={coche} className="peer sr-only" />
      <span className={PUCE}>{libelle}</span>
    </label>
  );
}

// Parcours juste après l'inscription : régime, allergies, goûts, budget, magasin.
// Chaque écran se passe, et tout reste modifiable dans le profil.
export function ParcoursBienvenue({ profil }: { profil: Profil }) {
  const t = useT();
  const [etat, envoyer, enCours] = useActionState<EtatFormulaire, FormData>(enregistrerParcours, {});
  const [ecran, setEcran] = useState(0);
  const [alerte, setAlerte] = useState<string | null>(null);
  const formulaire = useRef<HTMLFormElement>(null);

  useEffect(() => {
    try {
      localStorage.setItem("yummizy-accueil-vu", "1");
    } catch {}
  }, []);
  useEffect(() => {
    window.scrollTo({ top: 0 });
  }, [ecran]);

  const coches = (nom: string) => formulaire.current?.querySelectorAll(`input[name="${nom}"]:checked`).length ?? 0;
  const suivant = () => {
    // RGPD : régime et allergies demandent un accord à part, vérifié avant d'avancer.
    if (ecran === 0 && coches("regimes") > 0 && coches("consentement_regimes") === 0) {
      return setAlerte(t("Coche la case d'accord pour enregistrer ton régime, ou décoche les régimes."));
    }
    if (ecran === 1 && coches("allergies") > 0 && coches("consentement_allergies") === 0) {
      return setAlerte(t("Coche la case d'accord pour enregistrer tes allergies, ou décoche-les."));
    }
    setAlerte(null);
    setEcran((e) => e + 1);
  };

  const ecrans = [
    { titre: t("Tu manges comment ?"), sousTitre: t("Coche ce qui te concerne, ou rien du tout.") },
    { titre: t("Des allergies ou intolérances ?"), sousTitre: t("Les recettes qui en contiennent ne te seront pas proposées.") },
    { titre: t("Ce que tu aimes, ce que tu n'aimes pas"), sousTitre: t("Pour te proposer des recettes qui te ressemblent.") },
    { titre: t("Ton budget courses"), sousTitre: t("Pour que tes courses le respectent.") },
    { titre: t("Où fais-tu tes courses ?"), sousTitre: t("On prépare ta liste pour le magasin que tu choisis.") },
  ];
  const visible = (i: number) => (i === ecran ? "flex" : "hidden");

  return (
    <div className="mx-auto flex max-w-lg flex-col gap-6">
      <div className="flex items-center justify-between gap-3">
        <div className="flex gap-1.5" aria-label={t("Étape {n} sur {total}", { n: ecran + 1, total: ecrans.length })}>
          {ecrans.map((_, i) => (
            <span key={i} className={`h-2 rounded-full transition-all ${i === ecran ? "w-7 bg-sauge" : i < ecran ? "w-2 bg-sauge/50" : "w-2 bg-trait"}`} />
          ))}
        </div>
        <Link href="/" className="min-h-11 content-center rounded-full px-4 font-semibold text-gris hover:bg-creme-fonce">
          {t("Passer")}
        </Link>
      </div>

      <div>
        <h1 className="font-titre text-3xl leading-tight font-extrabold">
          {ecran === 0 && profil.prenom ? t("Bienvenue, {prenom} !", { prenom: profil.prenom }) + " " : ""}
          {insecable(ecrans[ecran].titre)}
        </h1>
        <p className="mt-1 text-gris">{ecrans[ecran].sousTitre}</p>
      </div>

      <form
        ref={formulaire}
        action={envoyer}
        onKeyDown={(e) => {
          // Entrée dans un champ : on passe à l'écran suivant au lieu d'enregistrer.
          if (e.key === "Enter" && e.target instanceof HTMLInputElement && ecran < ecrans.length - 1) {
            e.preventDefault();
            suivant();
          }
        }}
        className="flex flex-col gap-6"
      >
        <input type="hidden" name="prenom" value={profil.prenom ?? ""} />

        {/* 1. Régime et objectif */}
        <fieldset className={`${visible(0)} flex-col gap-4`}>
          <div className="flex flex-wrap gap-2">
            {RESTRICTIONS.map((r) => (
              <Puce key={r} name="regimes" value={r} libelle={t(REGIMES[r])} coche={profil.regimes.includes(r)} />
            ))}
          </div>
          <CaseAccord
            name="consentement_regimes"
            pour="regimes"
            coche={Boolean(profil.regimes_consentement_le)}
            titre={t("Coche cette case pour enregistrer ton régime")}
            titreOk={t("✓ Ton régime sera enregistré")}
          >
            {t("J'accepte que mes choix de régime soient enregistrés pour filtrer mes recettes. Personne d'autre ne les voit, et je peux les retirer à tout moment en décochant cette case.")}{" "}
            <Link href="/confidentialite" target="_blank" className="font-medium text-sauge underline underline-offset-4">
              {t("En savoir plus")}
            </Link>
          </CaseAccord>
          <p className="text-sm font-medium">{t("Ton objectif")}</p>
          <div className="-mt-2 flex flex-wrap gap-2">
            {[null, ...OBJECTIFS].map((o) => (
              <Puce
                key={o ?? "aucun"}
                type="radio"
                name="objectif"
                value={o ?? ""}
                coche={profil.objectif === o}
                libelle={
                  <>
                    {o ? t(REGIMES[o]) : t("Pas d'objectif")}
                    {o === "leger" && <span className="ml-1 font-normal opacity-75">({t("faible en calories")})</span>}
                  </>
                }
              />
            ))}
          </div>
        </fieldset>

        {/* 2. Allergies */}
        <fieldset className={`${visible(1)} flex-col gap-4`}>
          <div className="flex flex-wrap gap-2">
            {LISTE_ALLERGENES.map((a) => (
              <Puce key={a} name="allergies" value={a} libelle={t(ALLERGENES[a])} coche={profil.allergies.includes(a)} />
            ))}
          </div>
          <CaseAccord
            name="consentement_allergies"
            pour="allergies"
            coche={Boolean(profil.allergies_consentement_le)}
            titre={t("Coche cette case pour enregistrer tes allergies")}
            titreOk={t("✓ Tes allergies seront enregistrées")}
          >
            {t("J'accepte que mes allergies et intolérances soient enregistrées pour filtrer mes recettes. Personne d'autre ne les voit, et je peux les retirer à tout moment en décochant cette case.")}
          </CaseAccord>
          <p className="text-xs text-gris">{t("Les allergènes sont repérés à partir des ingrédients : vérifie toujours les étiquettes des produits.")}</p>
        </fieldset>

        {/* 3. Goûts */}
        <fieldset className={`${visible(2)} flex-col gap-4`}>
          <div className="flex flex-col gap-1.5">
            <label htmlFor="bienvenue-evites" className="text-sm font-medium">
              {t("Ce que tu n'aimes pas")}
            </label>
            <input
              id="bienvenue-evites"
              name="aliments_evites"
              defaultValue={profil.aliments_evites.join(", ")}
              placeholder={t("ex. coriandre, champignons, olives")}
              maxLength={600}
              className="h-12 rounded-xl border border-trait bg-carte px-4 text-base focus:border-sauge"
            />
            <p className="text-sm text-gris">{t("Sépare par des virgules. Les recettes avec ces ingrédients seront cachées.")}</p>
          </div>
          <p className="text-sm font-medium">
            {t("Tes cuisines préférées")} <span className="font-normal text-gris">({t("facultatif, elles passeront en premier")})</span>
          </p>
          <div className="-mt-2 flex flex-wrap gap-2">
            {Object.entries(ORIGINES)
              .map(([cle, libelle]) => [cle, t(libelle)] as const)
              .sort((a, b) => a[1].localeCompare(b[1]))
              .map(([cle, libelle]) => (
                <Puce key={cle} name="cuisines" value={cle} libelle={libelle} coche={profil.cuisines_preferees.includes(cle)} />
              ))}
          </div>
        </fieldset>

        {/* 4. Budget */}
        <fieldset className={`${visible(3)} flex-col gap-4`}>
          <div className="grid grid-cols-2 gap-4">
            <label className="flex flex-col gap-1.5 text-sm font-medium">
              {t("Budget courses / semaine")}
              <span className="relative">
                <input
                  name="budget"
                  type="number"
                  inputMode="decimal"
                  min={0}
                  max={2000}
                  placeholder={t("ex. 50")}
                  defaultValue={profil.budget_hebdo_euros ?? ""}
                  className="h-12 w-full rounded-xl border border-trait bg-carte pr-9 pl-4 text-base font-normal focus:border-sauge"
                />
                <span className="absolute top-1/2 right-4 -translate-y-1/2 font-normal text-gris">€</span>
              </span>
            </label>
            <label className="flex flex-col gap-1.5 text-sm font-medium">
              {t("Nombre de personnes")}
              <input
                name="nb_personnes"
                type="number"
                inputMode="numeric"
                min={1}
                max={12}
                defaultValue={profil.nb_personnes}
                className="h-12 rounded-xl border border-trait bg-carte px-4 text-base font-normal focus:border-sauge"
              />
            </label>
          </div>
          <label className="flex cursor-pointer items-start gap-3 rounded-xl bg-pousse-clair/60 p-3 text-sm">
            <input type="checkbox" name="bio" value="oui" defaultChecked={profil.prefere_bio} className="mt-0.5 size-5 shrink-0 accent-sauge" />
            <span>
              <span className="font-medium">{t("Je préfère le bio")}</span>
              <span className="block text-gris">{t("On privilégiera les produits bio quand ton drive sera prêt.")}</span>
            </span>
          </label>
        </fieldset>

        {/* 5. Magasin */}
        <div className={`${visible(4)} flex-col gap-3`}>
          <button
            type="submit"
            name="suite"
            value="/magasin"
            disabled={enCours}
            className="min-h-12 rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce disabled:opacity-60"
          >
            {enCours ? t("Un instant…") : t("Choisir mon magasin")}
          </button>
          <button
            type="submit"
            name="suite"
            value="/"
            disabled={enCours}
            className="min-h-12 rounded-full border-2 border-sauge px-6 font-semibold text-sauge hover:bg-sauge-clair disabled:opacity-60"
          >
            {t("Plus tard, voir les recettes")}
          </button>
        </div>

        {(alerte || etat.erreur) && (
          <p role="alert" className="rounded-xl border-2 border-sauge bg-sauge-clair px-4 py-3 text-sm font-semibold text-sauge-fonce">
            {alerte ?? t(etat.erreur!)}
          </p>
        )}

        {ecran < ecrans.length - 1 && (
          <div className="flex gap-3">
            {ecran > 0 && (
              <button
                type="button"
                onClick={() => {
                  setAlerte(null);
                  setEcran((e) => e - 1);
                }}
                className="min-h-12 rounded-full px-5 font-semibold text-gris hover:bg-creme-fonce"
              >
                {t("Retour")}
              </button>
            )}
            <button
              type="button"
              onClick={suivant}
              className="min-h-12 flex-1 rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
            >
              {t("Suivant")}
            </button>
          </div>
        )}
        <p className="text-center text-xs text-gris">{t("Tout reste modifiable plus tard dans ton profil.")}</p>
      </form>
    </div>
  );
}
