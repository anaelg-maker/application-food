import Link from "next/link";
import { ajouterAuPlacard, changerQuantite, retirerDuPlacard } from "@/app/placard/actions";
import { BoutonEnvoi } from "@/components/bouton-semaine";
import { LIBELLES_RAYONS, ORDRE_RAYONS, formaterQuantite } from "@/lib/courses";
import { UNITES_PLACARD } from "@/lib/quantites";
import { monPlacard, normaliserNom } from "@/lib/placard";
import { profilConnecte } from "@/lib/profil";
import { tousLesIngredients } from "@/lib/recettes";
import { supabaseEstConfigure } from "@/lib/supabase/config";
import { localeDe, tt, type Traducteur } from "@/i18n/langues";
import { langueActuelle, titreTraduit, traducteur } from "@/i18n/serveur";

// Page propre à chaque personne : toujours calculée à la demande.
export const dynamic = "force-dynamic";

export const generateMetadata = titreTraduit("Mon placard");

// Ce qu'on a presque toujours chez soi : proposé en un geste.
const BASIQUES = [
  tt("Sel"),
  tt("Poivre"),
  tt("Huile d'olive"),
  tt("Sucre"),
  tt("Farine"),
  tt("Ail"),
  tt("Oignon"),
  tt("Riz basmati"),
  tt("Spaghetti"),
  tt("Sauce soja"),
  tt("Cumin"),
  tt("Curry en poudre"),
  tt("Tomates concassées"),
  tt("Œufs"),
];

// Quantité facultative : vide = « j'en ai, sans savoir combien ».
function ChampsQuantite({
  cle,
  quantite = null,
  unite = null,
  t,
}: {
  cle: string;
  quantite?: number | null;
  unite?: string | null;
  t: Traducteur;
}) {
  return (
    <span className="flex min-w-0 flex-[1_1_9rem] gap-1">
      <label className="sr-only" htmlFor={`q-${cle}`}>
        {t("Quantité (facultatif)")}
      </label>
      <input
        id={`q-${cle}`}
        name="quantite"
        inputMode="decimal"
        defaultValue={quantite ?? ""}
        placeholder={t("Qté")}
        pattern="[0-9]+([.,][0-9]+)?"
        className="h-12 w-20 min-w-0 flex-1 rounded-full border border-trait bg-carte px-4 text-base placeholder:text-gris focus:border-sauge"
      />
      <label className="sr-only" htmlFor={`u-${cle}`}>
        {t("Unité")}
      </label>
      <select
        id={`u-${cle}`}
        name="unite"
        defaultValue={unite ?? "g"}
        className="h-12 rounded-full border border-trait bg-carte px-3 text-base"
      >
        {UNITES_PLACARD.map((u) => (
          <option key={u} value={u}>
            {t(u)}
          </option>
        ))}
      </select>
    </span>
  );
}

export default async function PagePlacard() {
  const [profil, t, langue] = await Promise.all([profilConnecte(), traducteur(), langueActuelle()]);
  const locale = localeDe(langue);

  if (!profil) {
    return (
      <div className="mx-auto flex max-w-sm flex-col items-center gap-4 py-12 text-center">
        <h1 className="font-titre text-3xl font-extrabold">{t("Mon placard")}</h1>
        <p className="text-gris">
          {supabaseEstConfigure
            ? t("Crée un compte pour noter ce que tu as chez toi : on ne te le fera pas racheter.")
            : t("Mode démo : le placard sera disponible dès que Supabase sera branché.")}
        </p>
        {supabaseEstConfigure && (
          <>
          <Link
            href="/inscription"
            className="inline-flex min-h-12 w-full items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
          >
            {t("Créer un compte")}
          </Link>
          <Link href="/connexion?suite=/placard" className="min-h-11 content-center font-medium text-sauge underline underline-offset-4">
            {t("J'ai déjà un compte")}
          </Link>
          </>
        )}
      </div>
    );
  }

  const [placard, ingredients] = await Promise.all([monPlacard(profil.id), tousLesIngredients()]);
  const dansLePlacard = new Set(placard.map((a) => normaliserNom(a.nom)));
  const rayonDe = new Map(ingredients.map((i) => [normaliserNom(i.nom), i.rayon]));
  const suggestions = BASIQUES.filter((b) => !dansLePlacard.has(normaliserNom(b))).slice(0, 8);

  // Un article tapé à la main (« Pâtes », « Sel ») n'a pas toujours son nom exact dans la base :
  // on prend le rayon d'un ingrédient connu qui commence pareil, et les basiques vont à l'épicerie.
  const basiques = new Set(BASIQUES.map(normaliserNom));
  const rayonArticle = (nom: string) => {
    const n = normaliserNom(nom);
    const exact = rayonDe.get(n);
    if (exact) return exact;
    if (basiques.has(n)) return "epicerie";
    // « Pâtes » : d'abord les ingrédients qui commencent par ce mot entier (« Pâtes courtes »),
    // puis par son singulier ; le rayon le plus fréquent l'emporte.
    const racine = n.replace(/(s|x)$/, "");
    for (const mot of [n, racine]) {
      if (mot.length < 3) continue;
      const compte = new Map<string, number>();
      for (const [connu, r] of rayonDe) {
        if (connu === mot || connu.startsWith(mot + " ")) compte.set(r, (compte.get(r) ?? 0) + 1);
      }
      const meilleur = [...compte].sort((a, b) => b[1] - a[1])[0];
      if (meilleur) return meilleur[0];
    }
    return undefined;
  };

  const groupes = [...ORDRE_RAYONS, "autre"]
    .map((rayon) => ({
      rayon,
      articles: placard.filter((a) => {
        const r = rayonArticle(a.nom);
        return rayon === "autre" ? !r || !ORDRE_RAYONS.includes(r) : r === rayon;
      }),
    }))
    .filter((g) => g.articles.length > 0);

  return (
    <div className="mx-auto flex max-w-2xl flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-extrabold">{t("Mon placard")}</h1>
        <p className="mt-1 text-gris">
          {t(
            "Ce que tu as déjà chez toi sort de ta liste de courses. Indique les quantités si tu veux : ce que tu cuisines s'en déduit tout seul. Quand tu n'en as plus, il revient dans tes prochaines courses.",
          )}
        </p>
      </div>

      <form action={ajouterAuPlacard.bind(null, null)} className="flex flex-wrap gap-2">
        <label htmlFor="nouvel-ingredient" className="sr-only">
          {t("Ajouter un ingrédient")}
        </label>
        <input
          id="nouvel-ingredient"
          name="nom"
          list="ingredients-connus"
          required
          maxLength={80}
          autoComplete="off"
          placeholder={t("Riz, lentilles, curry…")}
          className="h-12 min-w-0 basis-full rounded-full border border-trait bg-carte px-5 text-base placeholder:text-gris focus:border-sauge"
        />
        <ChampsQuantite cle="nouveau" t={t} />
        <datalist id="ingredients-connus">
          {ingredients
            .filter((i) => !dansLePlacard.has(normaliserNom(i.nom)))
            .map((i) => (
              <option key={i.nom} value={i.libelle} />
            ))}
        </datalist>
        <BoutonEnvoi
          enCours="…"
          className="min-h-12 shrink-0 rounded-full bg-sauge px-5 font-semibold text-white hover:bg-sauge-fonce"
        >
          {t("Ajouter")}
        </BoutonEnvoi>
      </form>

      {suggestions.length > 0 && (
        <section className="flex flex-col gap-2">
          <h2 className="text-sm font-medium">{t("Les basiques, en un geste")}</h2>
          <ul className="flex flex-wrap gap-2">
            {suggestions.map((nom) => (
              <li key={nom}>
                <form action={ajouterAuPlacard.bind(null, nom)}>
                  <BoutonEnvoi
                    enCours={t(nom)}
                    className="min-h-11 rounded-full border border-dashed border-sauge px-4 text-sm font-medium text-sauge-fonce hover:bg-sauge-clair"
                  >
                    + {t(nom)}
                  </BoutonEnvoi>
                </form>
              </li>
            ))}
          </ul>
        </section>
      )}

      {placard.length === 0 ? (
        <div className="rounded-carte border border-dashed border-trait p-8 text-center">
          <p className="font-titre text-xl">{t("Ton placard est vide.")}</p>
          <p className="mt-1 text-gris">{t("Ajoute ce que tu as déjà, ou appuie sur les basiques au-dessus.")}</p>
        </div>
      ) : (
        groupes.map((g) => (
          <section key={g.rayon} className="rounded-carte border border-trait bg-carte p-4">
            <h2 className="font-titre text-lg font-extrabold">{t(LIBELLES_RAYONS[g.rayon] ?? tt("Divers"))}</h2>
            <ul className="mt-2 divide-y divide-trait">
              {g.articles.map((a) => (
                <li key={a.nom} className="relative flex min-h-12 flex-wrap items-center gap-x-1 gap-y-1 py-1">
                  <span className="mr-auto">
                    {t(a.nom)}
                    {a.quantite !== null && (
                      <span className="ml-2 font-medium text-sauge-fonce">{formaterQuantite(a.quantite, a.unite, t, locale)}</span>
                    )}
                  </span>
                  <div className="contents">
                    <details className="order-last open:basis-full sm:order-none sm:open:basis-auto">
                      <summary className="flex min-h-11 cursor-pointer list-none items-center px-2 text-sm font-medium text-sauge underline-offset-4 hover:underline">
                        {t("Quantité")}
                      </summary>
                      <form
                        action={changerQuantite.bind(null, a.nom)}
                        className="mb-2 flex gap-2 sm:absolute sm:right-4 sm:z-10 sm:w-80 sm:rounded-2xl sm:border sm:border-trait sm:bg-carte sm:p-3 sm:shadow-lg"
                      >
                        <ChampsQuantite cle={a.nom} quantite={a.quantite} unite={a.unite} t={t} />
                        <BoutonEnvoi enCours="…" className="min-h-11 shrink-0 rounded-full bg-sauge px-4 text-sm font-semibold text-white">
                          OK
                        </BoutonEnvoi>
                      </form>
                    </details>
                    <form action={retirerDuPlacard.bind(null, a.nom)}>
                      <BoutonEnvoi
                        enCours="…"
                        aria-label={t("Je n'ai plus de {nom}", { nom: t(a.nom) })}
                        className="min-h-11 px-2 text-sm font-medium text-gris underline-offset-4 hover:underline"
                      >
                        {t("Je n'en ai plus")}
                      </BoutonEnvoi>
                    </form>
                  </div>
                </li>
              ))}
            </ul>
          </section>
        ))
      )}
    </div>
  );
}
