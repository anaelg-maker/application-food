import Link from "next/link";
import { ImportRecette } from "@/components/import-recette";
import { iaDisponible } from "@/lib/import-recette";
import { formaterDuree } from "@/lib/libelles";
import { profilConnecte } from "@/lib/profil";
import { mesRecettesPerso } from "@/lib/recettes-perso";
import { titreTraduit, traducteur } from "@/i18n/serveur";

export const dynamic = "force-dynamic";
export const generateMetadata = titreTraduit("Mes recettes");

export default async function PageMesRecettes() {
  const [profil, t] = await Promise.all([profilConnecte(), traducteur()]);
  if (!profil) {
    return (
      <div className="mx-auto flex max-w-sm flex-col items-center gap-4 py-12 text-center">
        <h1 className="font-titre text-3xl font-extrabold">{t("Mes recettes")}</h1>
        <p className="text-gris">{t("Crée un compte pour ajouter tes propres recettes, depuis un lien ou une photo.")}</p>
        <Link
          href="/inscription"
          className="inline-flex min-h-12 w-full items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
        >
          {t("Créer un compte")}
        </Link>
      </div>
    );
  }

  const recettes = await mesRecettesPerso(profil.id);
  return (
    <div className="mx-auto flex max-w-2xl flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-extrabold">{t("Mes recettes")}</h1>
        <p className="mt-1 text-gris">
          {t("Une vidéo TikTok, un site de recettes, une page de livre en photo : l'IA la met au propre.")}
        </p>
      </div>
      <ImportRecette actif={iaDisponible()} />
      {recettes.length > 0 && (
        <ul className="flex flex-col gap-2">
          {recettes.map((r) => (
            <li key={r.id}>
              <Link
                href={`/mes-recettes/${r.id}`}
                className="flex items-center justify-between gap-3 rounded-carte border border-trait bg-carte p-4 hover:border-sauge"
              >
                <span className="font-semibold">{r.titre}</span>
                <span className="shrink-0 text-sm text-gris">
                  {formaterDuree(r.temps_preparation_min + r.temps_cuisson_min)}
                </span>
              </Link>
            </li>
          ))}
        </ul>
      )}
    </div>
  );
}
