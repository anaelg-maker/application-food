import Link from "next/link";
import { ChoixMagasin } from "@/components/choix-magasin";
import { profilConnecte } from "@/lib/profil";
import { titreTraduit, traducteur } from "@/i18n/serveur";

export const dynamic = "force-dynamic";
export const generateMetadata = titreTraduit("Mon magasin");

export default async function PageMagasin() {
  const [profil, t] = await Promise.all([profilConnecte(), traducteur()]);

  if (!profil) {
    return (
      <div className="mx-auto flex max-w-sm flex-col items-center gap-4 py-12 text-center">
        <h1 className="font-titre text-3xl font-extrabold">{t("Mon magasin")}</h1>
        <p className="text-gris">{t("Crée un compte pour choisir le magasin où tu fais tes courses.")}</p>
        <Link
          href="/inscription"
          className="inline-flex min-h-12 w-full items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
        >
          {t("Créer un compte")}
        </Link>
        <Link href="/connexion?suite=/magasin" className="min-h-11 content-center font-medium text-sauge underline underline-offset-4">
          {t("J'ai déjà un compte")}
        </Link>
      </div>
    );
  }

  return (
    <div className="mx-auto flex max-w-2xl flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-extrabold">{t("Mon magasin")}</h1>
        <p className="mt-1 text-gris">{t("Choisis le magasin où tu fais tes courses. Tu pourras en changer quand tu veux.")}</p>
      </div>
      {profil.magasin && (
        <div className="rounded-carte bg-pousse-clair p-4 text-pousse-fonce">
          <p className="text-sm">{t("Ton magasin actuel")}</p>
          <p className="font-semibold">{profil.magasin.nom}</p>
          {profil.magasin.adresse && <p className="text-sm">{profil.magasin.adresse}</p>}
          {profil.boucherie && <p className="mt-2 text-sm">{t("Viande : {nom}", { nom: profil.boucherie.nom })}</p>}
        </div>
      )}
      <ChoixMagasin
        magasinActuel={profil.magasin?.osm_id ?? null}
        regimeViande={profil.regimes.includes("halal") ? "halal" : profil.regimes.includes("casher") ? "casher" : null}
        boucherieActuelle={profil.boucherie?.osm_id ?? null}
      />
    </div>
  );
}
