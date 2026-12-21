import type { Metadata } from "next";
import Link from "next/link";
import { ChoixMagasin } from "@/components/choix-magasin";
import { profilConnecte } from "@/lib/profil";

export const dynamic = "force-dynamic";
export const metadata: Metadata = { title: "Mon magasin" };

export default async function PageMagasin() {
  const profil = await profilConnecte();

  if (!profil) {
    return (
      <div className="mx-auto flex max-w-sm flex-col items-center gap-4 py-12 text-center">
        <h1 className="font-titre text-3xl font-extrabold">Mon magasin</h1>
        <p className="text-gris">Crée un compte pour choisir le magasin où tu fais tes courses.</p>
        <Link
          href="/inscription"
          className="inline-flex min-h-12 w-full items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
        >
          Créer un compte
        </Link>
      </div>
    );
  }

  return (
    <div className="mx-auto flex max-w-2xl flex-col gap-6">
      <div>
        <h1 className="font-titre text-3xl font-extrabold">Mon magasin</h1>
        <p className="mt-1 text-gris">Choisis le magasin où tu fais tes courses. Tu pourras en changer quand tu veux.</p>
      </div>
      {profil.magasin && (
        <div className="rounded-carte bg-pousse-clair p-4 text-pousse-fonce">
          <p className="text-sm">Ton magasin actuel</p>
          <p className="font-semibold">{profil.magasin.nom}</p>
          {profil.magasin.adresse && <p className="text-sm">{profil.magasin.adresse}</p>}
          {profil.boucherie && <p className="mt-2 text-sm">Viande : {profil.boucherie.nom}</p>}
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
