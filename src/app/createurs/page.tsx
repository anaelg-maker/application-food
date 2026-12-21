import Link from "next/link";
import { tousLesCreateurs } from "@/lib/recettes";
import { titreTraduit, traducteur } from "@/i18n/serveur";

export const generateMetadata = titreTraduit("Les créateurs");

// Liste des créateurs dont on s'est inspiré, avec un lien vers leur page.
export default async function PageCreateurs() {
  const [createurs, t] = await Promise.all([tousLesCreateurs(), traducteur()]);
  return (
    <div className="flex flex-col gap-6">
      <header className="flex flex-col gap-2">
        <h1 className="font-titre text-3xl font-extrabold">{t("Les créateurs")}</h1>
        <p className="text-gris">{t("Nos recettes sont inspirées de leurs vidéos. Merci à eux !")}</p>
      </header>
      <ul className="grid grid-cols-1 gap-3 sm:grid-cols-2 lg:grid-cols-3">
        {createurs.map((c) => (
          <li key={c.pseudo}>
            <Link
              href={`/createurs/${encodeURIComponent(c.pseudo)}`}
              className="flex items-center gap-3 rounded-carte border border-trait bg-carte p-4 hover:shadow-md"
            >
              <span
                aria-hidden
                className="flex size-11 shrink-0 items-center justify-center rounded-full bg-soleil font-titre text-lg font-extrabold"
              >
                {c.pseudo.charAt(0).toUpperCase()}
              </span>
              <span className="flex min-w-0 flex-col">
                <span className="truncate font-semibold">{c.nom}</span>
                <span className="text-sm text-gris">
                  {c.nbRecettes > 1 ? t("{n} recettes", { n: c.nbRecettes }) : t("{n} recette", { n: c.nbRecettes })}
                </span>
              </span>
            </Link>
          </li>
        ))}
      </ul>
    </div>
  );
}
