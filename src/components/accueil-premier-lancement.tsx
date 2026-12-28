"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { useEffect, useRef, useState } from "react";
import { SymboleLogo } from "@/components/logo";
import { NOM_APPLI } from "@/lib/appli";
import { useT } from "@/i18n/client";
import { insecable } from "@/lib/typo";

// Petit accueil en 3 écrans, montré une seule fois au premier lancement.
const CLE = "yummizy-accueil-vu";
// Pages où l'accueil gênerait (liens reçus par e-mail, pages légales).
const PAGES_SANS_ACCUEIL = ["/auth", "/mot-de-passe", "/confidentialite", "/mentions-legales", "/reglement", "/connexion", "/inscription", "/bienvenue"];

export function AccueilPremierLancement() {
  const t = useT();
  const chemin = usePathname();
  const [visible, setVisible] = useState(false);
  const [ecran, setEcran] = useState(0);
  const piste = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (PAGES_SANS_ACCUEIL.some((p) => chemin.startsWith(p))) return;
    try {
      if (!localStorage.getItem(CLE)) setVisible(true);
    } catch {
      // Stockage indisponible (navigation privée stricte) : pas d'accueil.
    }
  }, [chemin]);

  useEffect(() => {
    if (!visible) return;
    const avant = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    return () => {
      document.body.style.overflow = avant;
    };
  }, [visible]);

  if (!visible) return null;

  const fermer = () => {
    try {
      localStorage.setItem(CLE, "1");
    } catch {}
    setVisible(false);
  };
  const aller = (n: number) => {
    const el = piste.current;
    if (el) el.scrollTo({ left: n * el.clientWidth, behavior: "smooth" });
  };
  const suivre = () => {
    const el = piste.current;
    if (el) setEcran(Math.round(el.scrollLeft / el.clientWidth));
  };

  const ecrans = [
    {
      fond: "bg-soleil",
      illustration: <span className="text-7xl">📱🍝</span>,
      titre: t("Toi aussi, tu enregistres des recettes… sans jamais les faire ?"),
      texte: t("Pas le temps de cuisiner, pas l'énergie de faire les courses, et les vidéos sauvegardées s'empilent. On connaît."),
    },
    {
      fond: "bg-pousse",
      illustration: <SymboleLogo className="size-28" />,
      titre: t("Avec {appli}, tout devient simple", { appli: NOM_APPLI }),
      liste: [
        t("🍳 Des recettes faciles et rapides"),
        t("🛒 La liste de courses se fait toute seule"),
        t("💶 Ton budget est respecté"),
        t("🥫 Ton placard est géré : rien en double"),
      ],
    },
    {
      fond: "bg-tomate",
      illustration: <span className="text-7xl">🗓️✨</span>,
      titre: t("On s'y met ?"),
      texte: t("Choisis tes recettes de la semaine, on s'occupe du reste."),
    },
  ];
  const dernier = ecran === ecrans.length - 1;

  return (
    <div
      role="dialog"
      aria-modal="true"
      aria-label={t("Bienvenue sur {appli}", { appli: NOM_APPLI })}
      className="fixed inset-0 z-50 flex flex-col bg-creme pt-[env(safe-area-inset-top)] pb-[env(safe-area-inset-bottom)]"
    >
      <div className="flex justify-end px-4 py-3">
        <button type="button" onClick={fermer} className="min-h-11 rounded-full px-4 font-semibold text-gris hover:bg-creme-fonce">
          {t("Passer")}
        </button>
      </div>

      <div
        ref={piste}
        onScroll={suivre}
        className="flex flex-1 snap-x snap-mandatory overflow-x-auto [scrollbar-width:none] [&::-webkit-scrollbar]:hidden"
      >
        {ecrans.map((e, i) => (
          <section
            key={i}
            aria-hidden={i !== ecran}
            className="flex w-full shrink-0 snap-center flex-col items-center justify-center gap-8 overflow-y-auto px-8 text-center"
          >
            <div className="relative flex size-52 items-center justify-center">
              <span className={`absolute inset-0 rounded-[45%_55%_50%_50%/55%_45%_55%_45%] opacity-35 ${e.fond}`} />
              <span className="relative">{e.illustration}</span>
            </div>
            <div className="flex max-w-md flex-col gap-4">
              <h2 className="font-titre text-3xl leading-tight font-extrabold text-encre">{insecable(e.titre)}</h2>
              {e.texte && <p className="text-lg text-gris">{e.texte}</p>}
              {e.liste && (
                <ul className="flex flex-col gap-2.5 text-left text-lg text-encre">
                  {e.liste.map((l) => (
                    <li key={l} className="rounded-2xl bg-carte px-4 py-3 shadow-sm">
                      {l}
                    </li>
                  ))}
                </ul>
              )}
            </div>
          </section>
        ))}
      </div>

      <div className="mx-auto flex w-full max-w-md flex-col items-center gap-5 px-6 pt-4 pb-8">
        <div className="flex gap-2" aria-hidden>
          {ecrans.map((_, i) => (
            <button
              key={i}
              type="button"
              tabIndex={-1}
              onClick={() => aller(i)}
              className={`h-2.5 rounded-full transition-all ${i === ecran ? "w-7 bg-sauge" : "w-2.5 bg-trait"}`}
            />
          ))}
        </div>
        {dernier ? (
          <div className="flex w-full flex-col gap-3">
            <button
              type="button"
              onClick={fermer}
              className="min-h-12 w-full rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
            >
              {t("Découvrir les recettes")}
            </button>
            <Link
              href="/inscription"
              onClick={fermer}
              className="min-h-11 text-center font-semibold text-sauge underline underline-offset-4"
            >
              {t("Créer mon compte gratuit")}
            </Link>
          </div>
        ) : (
          <button
            type="button"
            onClick={() => aller(ecran + 1)}
            className="min-h-12 w-full rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
          >
            {t("Suivant")}
          </button>
        )}
      </div>
    </div>
  );
}
