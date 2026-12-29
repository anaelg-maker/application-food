import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { CarteRecette } from "@/components/carte-recette";
import { PartagerLien } from "@/components/partager-lien";
import { notesMoyennes } from "@/lib/avis";
import { NOM_APPLI } from "@/lib/appli";
import { profilConnecte } from "@/lib/profil";
import { chercherRecettes, recettesDuCreateur } from "@/lib/recettes";
import { langueActuelle, traducteur } from "@/i18n/serveur";

// Page d'un créateur : toutes les recettes inspirées de ses vidéos.
// Adresse courte à mettre dans sa bio : yummizy.com/createurs/<pseudo>.
export async function generateMetadata({ params }: PageProps<"/createurs/[pseudo]">): Promise<Metadata> {
  const trouve = await recettesDuCreateur((await params).pseudo);
  const t = await traducteur();
  if (!trouve) return { title: t("Créateur introuvable") };
  const titre = t("Les recettes de {nom}", { nom: trouve.createur.nom });
  const description = t("{n} recettes inspirées de {nom}, avec la liste de courses qui va avec.", {
    n: trouve.recettes.length,
    nom: trouve.createur.nom,
  });
  const image = trouve.recettes.find((r) => r.image_url)?.image_url;
  return {
    title: titre,
    description,
    alternates: { canonical: `/createurs/${encodeURIComponent(trouve.createur.pseudo)}` },
    openGraph: { title: `${titre} · ${NOM_APPLI}`, description, images: image ? [image] : undefined },
  };
}

export default async function PageCreateur({ params }: PageProps<"/createurs/[pseudo]">) {
  const trouve = await recettesDuCreateur((await params).pseudo);
  if (!trouve) notFound();
  const { createur } = trouve;
  const [t, langue, moyennes, profil] = await Promise.all([traducteur(), langueActuelle(), notesMoyennes(), profilConnecte()]);
  // Régime (halal, casher…), allergies et goûts du visiteur s'appliquent aussi ici.
  const permises = profil
    ? new Set(
        (
          await chercherRecettes({
            restrictions: profil.regimes,
            allergies: profil.allergies,
            alimentsEvites: profil.aliments_evites,
            equipements: profil.equipements,
          })
        ).map((r) => r.slug),
      )
    : null;
  const recettes = permises ? trouve.recettes.filter((r) => permises.has(r.slug)) : trouve.recettes;
  const initiale = createur.pseudo.charAt(0).toUpperCase();

  return (
    <div className="flex flex-col gap-8">
      <header className="flex flex-col items-center gap-4 rounded-carte border border-trait bg-carte px-6 py-8 text-center">
        <span
          aria-hidden
          className="flex size-20 items-center justify-center rounded-full bg-soleil font-titre text-4xl font-extrabold text-encre"
        >
          {initiale}
        </span>
        <div className="flex flex-col gap-2">
          <p className="text-sm font-medium tracking-wide text-terracotta uppercase">{t("Créateur")}</p>
          <h1 className="font-titre text-3xl leading-tight font-extrabold md:text-4xl">
            {t("Les recettes de {nom}", { nom: createur.nom })}
          </h1>
          <p className="max-w-xl text-gris">
            {t(
              "Ces recettes sont inspirées de ses vidéos, réécrites avec nos mots. Ajoute-les à ta semaine : {appli} prépare la liste de courses.",
              { appli: NOM_APPLI },
            )}
          </p>
        </div>
        <div className="flex flex-wrap justify-center gap-3">
          {createur.lien && (
            <a
              href={createur.lien}
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex min-h-12 items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
            >
              {t("Voir ses vidéos ↗")}
            </a>
          )}
          <PartagerLien titre={t("Les recettes de {nom}", { nom: createur.nom })} />
        </div>
      </header>

      <section className="flex flex-col gap-3">
        <p className="text-sm text-gris">
          {recettes.length > 1 ? t("{n} recettes", { n: recettes.length }) : t("{n} recette", { n: recettes.length })}
        </p>
        <ul className="grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {recettes.map((r) => (
            <li key={r.slug} className="flex">
              <CarteRecette recette={r} note={moyennes[r.slug]} t={t} langue={langue} />
            </li>
          ))}
        </ul>
      </section>

      <Link href="/" className="self-center font-semibold text-sauge underline underline-offset-4">
        {t("Découvrir toutes les recettes")}
      </Link>
    </div>
  );
}
