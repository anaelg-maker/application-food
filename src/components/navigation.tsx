"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { tt } from "@/i18n/langues";
import { useT } from "@/i18n/client";
import { IconeCourses, IconePlacard, IconeRecettes, IconeSemaine } from "./icones";

// Les 4 onglets de l'appli. Un seul geste pour passer de l'un à l'autre.
const ONGLETS = [
  { href: "/", libelle: tt("Recettes"), Icone: IconeRecettes },
  { href: "/semaine", libelle: tt("Semaine"), Icone: IconeSemaine },
  { href: "/courses", libelle: tt("Courses"), Icone: IconeCourses },
  { href: "/placard", libelle: tt("Placard"), Icone: IconePlacard },
];

const estActif = (chemin: string, href: string) =>
  href === "/" ? chemin === "/" || chemin.startsWith("/recettes") : chemin.startsWith(href);

export function NavigationBas() {
  const chemin = usePathname();
  const t = useT();
  return (
    <nav
      aria-label={t("Navigation principale")}
      className="fixed inset-x-0 bottom-0 z-20 border-t border-trait bg-carte/95 pb-[env(safe-area-inset-bottom)] backdrop-blur md:hidden"
    >
      <ul className="mx-auto grid max-w-md grid-cols-4">
        {ONGLETS.map(({ href, libelle, Icone }) => {
          const actif = estActif(chemin, href);
          return (
            <li key={href}>
              <Link
                href={href}
                aria-current={actif ? "page" : undefined}
                className={`flex min-h-16 flex-col items-center justify-center gap-1 text-xs font-medium ${
                  actif ? "text-sauge" : "text-gris"
                }`}
              >
                <Icone />
                {t(libelle)}
              </Link>
            </li>
          );
        })}
      </ul>
    </nav>
  );
}

export function NavigationHaut() {
  const chemin = usePathname();
  const t = useT();
  return (
    <nav aria-label={t("Navigation principale")} className="hidden md:block">
      <ul className="flex gap-1">
        {ONGLETS.map(({ href, libelle }) => {
          const actif = estActif(chemin, href);
          return (
            <li key={href}>
              <Link
                href={href}
                aria-current={actif ? "page" : undefined}
                className={`inline-flex min-h-11 items-center rounded-full px-4 text-sm font-medium ${
                  actif ? "bg-sauge-clair text-sauge-fonce" : "text-gris hover:bg-creme-fonce"
                }`}
              >
                {t(libelle)}
              </Link>
            </li>
          );
        })}
      </ul>
    </nav>
  );
}
