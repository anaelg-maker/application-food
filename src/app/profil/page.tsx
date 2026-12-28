import { EQUIPEMENTS, LIBELLES_EQUIPEMENT } from "@/lib/equipement";
import Link from "next/link";
import { deconnecter, enregistrerProfil, supprimerCompte } from "@/app/compte/actions";
import { Champ, Formulaire } from "@/components/formulaire";
import { RappelsNotifications } from "@/components/rappels-notifications";
import { ALLERGENES, LISTE_ALLERGENES } from "@/lib/allergenes";
import { OBJECTIFS, ORIGINES, REGIMES, RESTRICTIONS } from "@/lib/libelles";
import { profilConnecte } from "@/lib/profil";
import { ChoixLangue } from "@/components/choix-langue";
import { titreTraduit, traducteur } from "@/i18n/serveur";
import { CaseAccord } from "@/components/case-accord";

export const generateMetadata = titreTraduit("Mon profil");

export default async function PageProfil({ searchParams }: PageProps<"/profil">) {
  const [profil, { bienvenue, mot_de_passe }, t] = await Promise.all([profilConnecte(), searchParams, traducteur()]);

  if (!profil) {
    return (
      <div className="mx-auto flex max-w-sm flex-col items-center gap-4 py-12 text-center">
        <h1 className="font-titre text-3xl font-extrabold">{t("Ton profil")}</h1>
        <p className="text-gris">{t("Crée un compte pour voir les recettes adaptées à ton régime et à ton budget.")}</p>
        <Link
          href="/inscription"
          className="inline-flex min-h-12 w-full items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
        >
          {t("Créer un compte")}
        </Link>
        <Link href="/connexion" className="min-h-11 font-medium text-sauge underline underline-offset-4">
          {t("J'ai déjà un compte")}
        </Link>
        <div className="mt-4 w-full text-left">
          <ChoixLangue />
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto flex max-w-lg flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-extrabold">
          {bienvenue
            ? profil.prenom
              ? t("Bienvenue, {prenom} !", { prenom: profil.prenom })
              : t("Bienvenue !")
            : t("Mon profil")}
        </h1>
        <p className="mt-1 text-gris">
          {bienvenue
            ? t("Quelques choix rapides, et on te propose des recettes qui te ressemblent. Tout se modifie plus tard.")
            : t("Ces choix filtrent les recettes qu'on te propose.")}
        </p>
      </div>

      {mot_de_passe && (
        <p role="status" className="rounded-xl bg-pousse-clair px-4 py-3 text-sm text-pousse-fonce">
          {t("Ton nouveau mot de passe est enregistré.")}
        </p>
      )}

      <ChoixLangue />

      <Formulaire action={enregistrerProfil} boutonTexte="Enregistrer">
        <Champ label="Prénom" name="prenom" defaultValue={profil.prenom ?? ""} maxLength={60} autoComplete="given-name" />

        <fieldset className="flex flex-col gap-3">
          <legend className="text-sm font-medium">{t("Ton régime alimentaire")}</legend>
          <p className="-mt-1 text-sm text-gris">{t("Coche tout ce qui te concerne, ou rien.")}</p>
          <div className="flex flex-wrap gap-2">
            {RESTRICTIONS.map((r) => (
              <label key={r} className="cursor-pointer">
                <input
                  type="checkbox"
                  name="regimes"
                  value={r}
                  defaultChecked={profil.regimes.includes(r)}
                  className="peer sr-only"
                />
                <span className="inline-flex min-h-11 items-center rounded-full border border-trait bg-carte px-4 text-sm font-medium peer-checked:border-sauge peer-checked:bg-sauge peer-checked:text-white peer-focus-visible:outline-3 peer-focus-visible:outline-offset-2 peer-focus-visible:outline-sauge">
                  {t(REGIMES[r])}
                </span>
              </label>
            ))}
          </div>
          <CaseAccord
            name="consentement_regimes"
            pour="regimes"
            coche={Boolean(profil.regimes_consentement_le)}
            titre={t("Coche cette case pour enregistrer ton régime")}
            titreOk={t("✓ Ton régime sera enregistré")}
          >
            {t(
              "J'accepte que mes choix de régime soient enregistrés pour filtrer mes recettes. Personne d'autre ne les voit, et je peux les retirer à tout moment en décochant cette case.",
            )}{" "}
              <Link href="/confidentialite" className="font-medium text-sauge underline underline-offset-4">
                {t("En savoir plus")}
              </Link>
          </CaseAccord>
        </fieldset>

        <fieldset className="flex flex-col gap-3">
          <legend className="text-sm font-medium">{t("Ton objectif")}</legend>
          <div className="flex flex-wrap gap-2">
            {[null, ...OBJECTIFS].map((o) => (
              <label key={o ?? "aucun"} className="cursor-pointer">
                <input
                  type="radio"
                  name="objectif"
                  value={o ?? ""}
                  defaultChecked={profil.objectif === o}
                  className="peer sr-only"
                />
                <span className="inline-flex min-h-11 items-center rounded-full border border-trait bg-carte px-4 text-sm font-medium peer-checked:border-sauge peer-checked:bg-sauge peer-checked:text-white peer-focus-visible:outline-3 peer-focus-visible:outline-offset-2 peer-focus-visible:outline-sauge">
                  {o ? t(REGIMES[o]) : t("Pas d'objectif")}
                  {o === "leger" && <span className="ml-1 font-normal opacity-75">({t("faible en calories")})</span>}
                </span>
              </label>
            ))}
          </div>
        </fieldset>

        <fieldset className="flex flex-col gap-3">
          <legend className="text-sm font-medium">{t("Allergies et intolérances")}</legend>
          <p className="-mt-1 text-sm text-gris">{t("Les recettes qui en contiennent ne te seront pas proposées.")}</p>
          <div className="flex flex-wrap gap-2">
            {LISTE_ALLERGENES.map((a) => (
              <label key={a} className="cursor-pointer">
                <input
                  type="checkbox"
                  name="allergies"
                  value={a}
                  defaultChecked={profil.allergies.includes(a)}
                  className="peer sr-only"
                />
                <span className="inline-flex min-h-11 items-center rounded-full border border-trait bg-carte px-4 text-sm font-medium peer-checked:border-sauge peer-checked:bg-sauge peer-checked:text-white peer-focus-visible:outline-3 peer-focus-visible:outline-offset-2 peer-focus-visible:outline-sauge">
                  {t(ALLERGENES[a])}
                </span>
              </label>
            ))}
          </div>
          <CaseAccord
            name="consentement_allergies"
            pour="allergies"
            coche={Boolean(profil.allergies_consentement_le)}
            titre={t("Coche cette case pour enregistrer tes allergies")}
            titreOk={t("✓ Tes allergies seront enregistrées")}
          >
            {t(
              "J'accepte que mes allergies et intolérances soient enregistrées pour filtrer mes recettes. Personne d'autre ne les voit, et je peux les retirer à tout moment en décochant cette case.",
            )}
          </CaseAccord>
          <p className="text-xs text-gris">
            {t("Les allergènes sont repérés à partir des ingrédients : vérifie toujours les étiquettes des produits.")}
          </p>
        </fieldset>

        <fieldset className="flex flex-col gap-3">
          <legend className="text-sm font-medium">{t("Tes goûts")}</legend>
          <div className="flex flex-col gap-1.5">
            <label htmlFor="champ-aliments_evites" className="text-sm">
              {t("Ce que tu n'aimes pas")}
            </label>
            <input
              id="champ-aliments_evites"
              name="aliments_evites"
              defaultValue={profil.aliments_evites.join(", ")}
              placeholder={t("ex. coriandre, champignons, olives")}
              maxLength={600}
              aria-describedby="aide-aliments_evites"
              className="h-12 rounded-xl border border-trait bg-carte px-4 text-base focus:border-sauge"
            />
            <p id="aide-aliments_evites" className="text-sm text-gris">
              {t("Sépare par des virgules. Les recettes avec ces ingrédients seront cachées.")}
            </p>
          </div>
          <details className="group" open={profil.cuisines_preferees.length > 0}>
            <summary className="min-h-11 cursor-pointer content-center text-sm">
              {t("Tes cuisines préférées")}{" "}
              <span className="text-gris">({t("facultatif, elles passeront en premier")})</span>
            </summary>
          <div className="mt-2 flex flex-wrap gap-2">
            {Object.entries(ORIGINES)
              .map(([cle, libelle]) => [cle, t(libelle)] as const)
              .sort((a, b) => a[1].localeCompare(b[1]))
              .map(([cle, libelle]) => (
                <label key={cle} className="cursor-pointer">
                  <input
                    type="checkbox"
                    name="cuisines"
                    value={cle}
                    defaultChecked={profil.cuisines_preferees.includes(cle)}
                    className="peer sr-only"
                  />
                  <span className="inline-flex min-h-11 items-center rounded-full border border-trait bg-carte px-4 text-sm font-medium peer-checked:border-sauge peer-checked:bg-sauge peer-checked:text-white peer-focus-visible:outline-3 peer-focus-visible:outline-offset-2 peer-focus-visible:outline-sauge">
                    {libelle}
                  </span>
                </label>
              ))}
          </div>
          </details>
        </fieldset>

        <fieldset className="flex flex-col gap-2">
          <legend className="text-sm font-medium">{t("Ta cuisine : ce que tu as chez toi")}</legend>
          <p className="text-sm text-gris">
            {t("Décoche ce que tu n'as pas. Les recettes impossibles sans cet appareil seront cachées, et adaptées quand c'est possible.")}
          </p>
          <input type="hidden" name="equipements_formulaire" value="1" />
          <div className="flex flex-wrap gap-2">
            {EQUIPEMENTS.map((e) => (
              <label key={e} className="cursor-pointer">
                <input
                  type="checkbox"
                  name="equipements"
                  value={e}
                  defaultChecked={profil.equipements === null || profil.equipements.includes(e)}
                  className="peer sr-only"
                />
                <span className="inline-flex min-h-11 items-center rounded-full border border-trait bg-carte px-4 text-sm font-medium peer-checked:border-sauge peer-checked:bg-sauge peer-checked:text-white peer-focus-visible:outline-3 peer-focus-visible:outline-offset-2 peer-focus-visible:outline-sauge">
                  {t(LIBELLES_EQUIPEMENT[e])}
                </span>
              </label>
            ))}
          </div>
        </fieldset>

        <div className="grid grid-cols-2 gap-4">
          <Champ
            label="Budget courses / semaine"
            name="budget"
            type="number"
            inputMode="decimal"
            min={0}
            max={2000}
            step="1"
            placeholder="ex. 50"
            defaultValue={profil.budget_hebdo_euros ?? ""}
            aide="En euros."
          />
          <Champ
            label="Nombre de personnes"
            name="nb_personnes"
            type="number"
            inputMode="numeric"
            min={1}
            max={12}
            defaultValue={profil.nb_personnes}
            aide="À la maison."
          />
        </div>
        <label className="flex cursor-pointer items-start gap-3 rounded-xl bg-pousse-clair/60 p-3 text-sm">
          <input
            type="checkbox"
            name="bio"
            value="oui"
            defaultChecked={profil.prefere_bio}
            className="mt-0.5 size-5 shrink-0 accent-sauge"
          />
          <span>
            <span className="font-medium">{t("Je préfère le bio")}</span>
            <span className="block text-gris">{t("On privilégiera les produits bio quand ton drive sera prêt.")}</span>
          </span>
        </label>
      </Formulaire>

      <RappelsNotifications />

      <Link
        href="/magasin"
        className="flex items-center justify-between gap-3 rounded-carte border border-trait bg-carte p-4 hover:border-sauge"
      >
        <span className="min-w-0">
          <span className="block text-sm font-medium">{t("Mon magasin")}</span>
          <span className="block truncate text-sm text-gris">{profil.magasin?.nom ?? t("Pas encore choisi")}</span>
        </span>
        <span className="shrink-0 text-sm font-medium text-sauge underline underline-offset-4">
          {profil.magasin ? t("Changer") : t("Choisir")}
        </span>
      </Link>

      <div className="flex items-center justify-between border-t border-trait pt-4 text-sm text-gris">
        <span>{profil.email}</span>
        <form action={deconnecter}>
          <button type="submit" className="min-h-11 font-medium text-terracotta underline-offset-4 hover:underline">
            {t("Se déconnecter")}
          </button>
        </form>
      </div>

      <details className="rounded-carte border border-trait p-4">
        <summary className="min-h-11 cursor-pointer content-center text-sm font-medium text-terracotta">
          {t("Supprimer mon compte")}
        </summary>
        <div className="mt-3 flex flex-col gap-4">
          <p className="text-sm text-gris">
            {t("Ton compte et toutes tes données (profil, régime, budget) seront effacés pour de bon. On ne pourra pas les récupérer.")}
          </p>
          <Formulaire action={supprimerCompte} boutonTexte="Supprimer définitivement" danger>
            <Champ label="Écris SUPPRIMER pour confirmer" name="confirmation" autoComplete="off" required />
          </Formulaire>
        </div>
      </details>
    </div>
  );
}
