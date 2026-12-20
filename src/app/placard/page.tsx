import type { Metadata } from "next";
import Link from "next/link";
import { ajouterAuPlacard, retirerDuPlacard } from "@/app/placard/actions";
import { BoutonEnvoi } from "@/components/bouton-semaine";
import { LIBELLES_RAYONS, ORDRE_RAYONS } from "@/lib/courses";
import { monPlacard, normaliserNom } from "@/lib/placard";
import { profilConnecte } from "@/lib/profil";
import { tousLesIngredients } from "@/lib/recettes";
import { supabaseEstConfigure } from "@/lib/supabase/config";

// Page propre à chaque personne : toujours calculée à la demande.
export const dynamic = "force-dynamic";

export const metadata: Metadata = { title: "Mon placard" };

// Ce qu'on a presque toujours chez soi : proposé en un geste.
const BASIQUES = [
  "Sel",
  "Poivre",
  "Huile d'olive",
  "Sucre",
  "Farine",
  "Ail",
  "Oignon",
  "Riz basmati",
  "Spaghetti",
  "Sauce soja",
  "Cumin",
  "Curry en poudre",
  "Tomates concassées",
  "Œufs",
];

export default async function PagePlacard() {
  const profil = await profilConnecte();

  if (!profil) {
    return (
      <div className="mx-auto flex max-w-sm flex-col items-center gap-4 py-12 text-center">
        <h1 className="font-titre text-3xl font-semibold">Mon placard</h1>
        <p className="text-gris">
          {supabaseEstConfigure
            ? "Crée un compte pour noter ce que tu as chez toi : on ne te le fera pas racheter."
            : "Mode démo : le placard sera disponible dès que Supabase sera branché."}
        </p>
        {supabaseEstConfigure && (
          <Link
            href="/inscription"
            className="inline-flex min-h-12 w-full items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
          >
            Créer un compte
          </Link>
        )}
      </div>
    );
  }

  const [placard, ingredients] = await Promise.all([monPlacard(profil.id), tousLesIngredients()]);
  const dansLePlacard = new Set(placard.map(normaliserNom));
  const rayonDe = new Map(ingredients.map((i) => [normaliserNom(i.nom), i.rayon]));
  const suggestions = BASIQUES.filter((b) => !dansLePlacard.has(normaliserNom(b))).slice(0, 8);

  const groupes = [...ORDRE_RAYONS, "autre"]
    .map((rayon) => ({
      rayon,
      noms: placard.filter((nom) => {
        const r = rayonDe.get(normaliserNom(nom));
        return rayon === "autre" ? !r || !ORDRE_RAYONS.includes(r) : r === rayon;
      }),
    }))
    .filter((g) => g.noms.length > 0);

  return (
    <div className="mx-auto flex max-w-2xl flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-semibold">Mon placard</h1>
        <p className="mt-1 text-gris">
          Ce que tu as déjà chez toi sort de ta liste de courses. Quand tu n&apos;en as plus, appuie sur « Je n&apos;en ai
          plus » : il reviendra dans tes prochaines courses.
        </p>
      </div>

      <form action={ajouterAuPlacard.bind(null, null)} className="flex gap-2">
        <label htmlFor="nouvel-ingredient" className="sr-only">
          Ajouter un ingrédient
        </label>
        <input
          id="nouvel-ingredient"
          name="nom"
          list="ingredients-connus"
          required
          maxLength={80}
          autoComplete="off"
          placeholder="Riz, lentilles, curry…"
          className="h-12 min-w-0 flex-1 rounded-full border border-trait bg-carte px-5 text-base placeholder:text-gris focus:border-sauge"
        />
        <datalist id="ingredients-connus">
          {ingredients
            .filter((i) => !dansLePlacard.has(normaliserNom(i.nom)))
            .map((i) => (
              <option key={i.nom} value={i.nom} />
            ))}
        </datalist>
        <BoutonEnvoi
          enCours="…"
          className="min-h-12 shrink-0 rounded-full bg-sauge px-5 font-semibold text-white hover:bg-sauge-fonce"
        >
          Ajouter
        </BoutonEnvoi>
      </form>

      {suggestions.length > 0 && (
        <section className="flex flex-col gap-2">
          <h2 className="text-sm font-medium">Les basiques, en un geste</h2>
          <ul className="flex flex-wrap gap-2">
            {suggestions.map((nom) => (
              <li key={nom}>
                <form action={ajouterAuPlacard.bind(null, nom)}>
                  <BoutonEnvoi
                    enCours={nom}
                    className="min-h-11 rounded-full border border-dashed border-sauge px-4 text-sm font-medium text-sauge-fonce hover:bg-sauge-clair"
                  >
                    + {nom}
                  </BoutonEnvoi>
                </form>
              </li>
            ))}
          </ul>
        </section>
      )}

      {placard.length === 0 ? (
        <div className="rounded-carte border border-dashed border-trait p-8 text-center">
          <p className="font-titre text-xl">Ton placard est vide.</p>
          <p className="mt-1 text-gris">Ajoute ce que tu as déjà, ou appuie sur les basiques au-dessus.</p>
        </div>
      ) : (
        groupes.map((g) => (
          <section key={g.rayon} className="rounded-carte border border-trait bg-carte p-4">
            <h2 className="font-titre text-lg font-semibold">{LIBELLES_RAYONS[g.rayon] ?? "Divers"}</h2>
            <ul className="mt-2 divide-y divide-trait">
              {g.noms.map((nom) => (
                <li key={nom} className="flex min-h-12 items-center justify-between gap-3 py-1">
                  <span>{nom}</span>
                  <form action={retirerDuPlacard.bind(null, nom)}>
                    <BoutonEnvoi
                      enCours="…"
                      aria-label={`Je n'ai plus de ${nom}`}
                      className="min-h-11 px-2 text-sm font-medium text-gris underline-offset-4 hover:underline"
                    >
                      Je n&apos;en ai plus
                    </BoutonEnvoi>
                  </form>
                </li>
              ))}
            </ul>
          </section>
        ))
      )}
    </div>
  );
}
