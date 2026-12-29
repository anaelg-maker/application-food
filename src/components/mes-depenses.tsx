"use client";

import { useActionState, useRef, useState } from "react";
import { ajouterDepense, supprimerDepense, type EtatDepense } from "@/app/courses/depenses-actions";
import { reduirePhoto } from "@/components/import-recette";
import { CaseAccordIA, useAccordIA } from "@/components/accord-ia";
import type { BilanDepenses } from "@/lib/depenses";
import { formaterPrix } from "@/lib/libelles";
import { useLangue, useT } from "@/i18n/client";

// Jauge du budget de la semaine, à partir des tickets ou des montants saisis.
export function JaugeDepenses({ bilan, budget }: { bilan: BilanDepenses; budget: number | null }) {
  const t = useT();
  const { locale } = useLangue();
  const prix = (n: number) => formaterPrix(n, locale);
  const part = budget ? Math.min(100, Math.round((bilan.semaine / budget) * 100)) : 0;
  const depasse = budget != null && bilan.semaine > budget;
  return (
    <div className="flex flex-col gap-2">
      <p className="font-titre text-xl font-extrabold">
        {budget
          ? t("{depense} dépensés sur {budget} cette semaine", { depense: prix(bilan.semaine), budget: prix(budget) })
          : t("{depense} dépensés cette semaine", { depense: prix(bilan.semaine) })}
      </p>
      {budget != null && (
        <div className="h-3 overflow-hidden rounded-full bg-creme-fonce" role="img" aria-label={t("{n} % du budget", { n: part })}>
          <div className={`h-full rounded-full ${depasse ? "bg-tomate" : "bg-pousse"}`} style={{ width: `${part}%` }} />
        </div>
      )}
      <p className="text-sm text-gris">
        {depasse
          ? t("Budget dépassé de {ecart} cette semaine.", { ecart: prix(bilan.semaine - (budget ?? 0)) })
          : budget
            ? t("Il te reste {reste} cette semaine.", { reste: prix(budget - bilan.semaine) })
            : null}{" "}
        {t("Ce mois-ci : {mois}.", { mois: prix(bilan.mois) })}
      </p>
    </div>
  );
}

export function MesDepenses({ bilan, budget, iaActive }: { bilan: BilanDepenses; budget: number | null; iaActive: boolean }) {
  const t = useT();
  const { locale } = useLangue();
  const [etat, envoyer, enCours] = useActionState<EtatDepense, FormData>(ajouterDepense, {});
  const [lecture, setLecture] = useState(false);
  const formulaireTicket = useRef<HTMLFormElement>(null);
  const [accordIA, setAccordIA] = useAccordIA();
  const prix = (n: number) => formaterPrix(n, locale);

  return (
    <section className="flex flex-col gap-4 rounded-carte border border-trait bg-carte p-5">
      <div>
        <h2 className="font-titre text-xl font-extrabold">{t("Mes dépenses")}</h2>
        <p className="text-sm text-gris">{t("Ajoute le prix de tes courses pour suivre ton budget.")}</p>
      </div>
      <JaugeDepenses bilan={bilan} budget={budget} />

      {iaActive && (
        <form ref={formulaireTicket} action={envoyer} className="flex flex-col gap-2">
          <CaseAccordIA accord={accordIA} onChange={setAccordIA} />
          <label
            aria-disabled={!accordIA}
            className={`flex min-h-12 cursor-pointer items-center justify-center rounded-full bg-sauge px-5 text-center font-semibold text-white hover:bg-sauge-fonce ${enCours || !accordIA ? "pointer-events-none opacity-60" : ""}`}
          >
            {enCours && lecture ? t("L'IA lit ton ticket… (environ 10 s)") : t("📸 Photo de mon ticket")}
            <input
              type="file"
              accept="image/*"
              className="sr-only"
              disabled={!accordIA}
              onChange={async (e) => {
                const f = e.currentTarget.files?.[0];
                if (!f) return;
                const form = new FormData();
                form.set("ticket", await reduirePhoto(f));
                setLecture(true);
                envoyer(form);
                e.currentTarget.value = "";
              }}
            />
          </label>
        </form>
      )}

      <form
        action={(form) => {
          setLecture(false);
          return envoyer(form);
        }}
        className="flex flex-wrap items-end gap-2"
      >
        <label className="flex min-w-32 flex-1 flex-col gap-1.5 text-sm font-medium">
          {iaActive ? t("Ou tape le montant") : t("Montant de tes courses")}
          <span className="relative">
            <input
              name="montant"
              inputMode="decimal"
              placeholder="42,50"
              required
              className="h-12 w-full rounded-xl border border-trait bg-creme pr-9 pl-4 text-base focus:border-sauge"
            />
            <span className="absolute top-1/2 right-4 -translate-y-1/2 text-gris">€</span>
          </span>
        </label>
        <label className="flex flex-col gap-1.5 text-sm font-medium">
          {t("Date")}
          <input
            name="date"
            type="date"
            defaultValue={new Date().toLocaleDateString("fr-CA")}
            className="h-12 rounded-xl border border-trait bg-creme px-3 text-base focus:border-sauge"
          />
        </label>
        <button
          type="submit"
          disabled={enCours}
          className="min-h-12 rounded-full border-2 border-sauge px-5 font-semibold text-sauge hover:bg-sauge-clair disabled:opacity-60"
        >
          {t("Ajouter")}
        </button>
      </form>

      {etat.erreur && (
        <p role="alert" className="rounded-xl bg-terracotta-clair px-4 py-3 text-sm text-terracotta">
          {t(etat.erreur)}
        </p>
      )}
      {etat.message && etat.montant != null && (
        <p role="status" className="rounded-xl bg-pousse-clair px-4 py-3 text-sm text-pousse-fonce">
          {t(etat.message, { montant: prix(etat.montant) })}
        </p>
      )}

      {bilan.dernieres.length > 0 && (
        <ul className="flex flex-col divide-y divide-trait text-sm">
          {bilan.dernieres.map((d) => (
            <li key={d.id} className="flex items-center justify-between gap-3 py-2">
              <span className="min-w-0">
                <span className="font-semibold">{prix(d.montant)}</span>{" "}
                <span className="text-gris">
                  {new Date(`${d.achete_le}T12:00:00`).toLocaleDateString(locale, { weekday: "short", day: "numeric", month: "short" })}
                  {d.magasin ? ` · ${d.magasin}` : ""}
                  {d.source === "ticket" ? ` · ${t("ticket")}` : ""}
                </span>
              </span>
              <form action={supprimerDepense}>
                <input type="hidden" name="id" value={d.id} />
                <button type="submit" className="min-h-9 rounded-full px-3 text-gris hover:bg-creme-fonce" aria-label={t("Supprimer")}>
                  ✕
                </button>
              </form>
            </li>
          ))}
        </ul>
      )}
      <p className="text-xs text-gris">{t("On garde seulement le montant, la date et le magasin. La photo du ticket n'est pas enregistrée.")}</p>
    </section>
  );
}
