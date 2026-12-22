import Link from "next/link";
import { traducteur } from "@/i18n/serveur";

// Page 404 aux couleurs de Yummizy (lien mal copié depuis TikTok, recette retirée…).
export default async function PageIntrouvable() {
  const t = await traducteur();
  return (
    <div className="mx-auto flex max-w-sm flex-col items-center gap-4 py-12 text-center">
      <p className="text-5xl" aria-hidden>
        🍲
      </p>
      <h1 className="font-titre text-3xl font-extrabold">{t("Page introuvable")}</h1>
      <p className="text-gris">{t("Cette page n'existe pas ou plus. Les recettes, elles, t'attendent.")}</p>
      <Link
        href="/"
        className="inline-flex min-h-12 w-full items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
      >
        {t("Voir les recettes")}
      </Link>
    </div>
  );
}
