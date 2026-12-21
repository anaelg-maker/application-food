"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { monPlacard, normaliserNom, type ArticlePlacard } from "@/lib/placard";
import { profilConnecte } from "@/lib/profil";
import { additionner, UNITES_PLACARD } from "@/lib/quantites";
import { tousLesIngredients } from "@/lib/recettes";
import { creerClientServeur } from "@/lib/supabase/server";

async function utilisateur() {
  const profil = await profilConnecte();
  if (!profil) redirect("/connexion");
  return profil;
}

const rafraichir = () => {
  revalidatePath("/placard");
  revalidatePath("/courses");
};

// Lit une quantité tapée (« 1,5 ») et son unité dans un formulaire.
function lireQuantite(form?: FormData): { quantite: number | null; unite: string | null } {
  const brut = String(form?.get("quantite") ?? "").replace(",", ".").trim();
  const quantite = brut === "" ? null : Number(brut);
  if (quantite === null || !Number.isFinite(quantite) || quantite <= 0) return { quantite: null, unite: null };
  const unite = String(form?.get("unite") ?? "");
  return { quantite: Math.min(quantite, 99999999), unite: UNITES_PLACARD.includes(unite) ? unite : null };
}

export async function ajouterAuPlacard(nomDirect: string | null, form?: FormData) {
  const profil = await utilisateur();
  const nom = (nomDirect ?? String(form?.get("nom") ?? "")).trim().slice(0, 80);
  if (!nom) return;
  // On reprend l'orthographe d'un ingrédient connu (tapé en français ou dans la langue de l'appli),
  // pour qu'il soit reconnu dans les courses.
  const tape = normaliserNom(nom);
  const connu = (await tousLesIngredients()).find(
    (i) => normaliserNom(i.nom) === tape || normaliserNom(i.libelle) === tape,
  );
  const cle = normaliserNom(connu?.nom ?? nom);
  const { quantite, unite } = lireQuantite(form);
  const supabase = await creerClientServeur();

  // Déjà au placard (même écrit autrement) : on ajoute la quantité si on peut.
  const existant = (await monPlacard(profil.id)).find((a) => normaliserNom(a.nom) === cle);
  if (existant) {
    if (quantite !== null) await mettreAJour(profil.id, existant, { quantite, unite });
    rafraichir();
    return;
  }
  const propre = connu?.nom ?? nom.charAt(0).toUpperCase() + nom.slice(1);

  const { error } = await supabase
    .from("placard")
    .upsert({ utilisateur_id: profil.id, nom: propre, quantite, unite }, { ignoreDuplicates: true });
  if (error) console.error("Ajout au placard impossible :", error.message);
  rafraichir();
}

// Ajoute une quantité à un article existant (si les unités vont ensemble ; sinon on garde la nouvelle).
async function mettreAJour(
  utilisateurId: string,
  existant: ArticlePlacard,
  ajout: { quantite: number | null; unite: string | null },
) {
  if (ajout.quantite === null) return;
  const somme =
    existant.quantite === null
      ? null
      : additionner({ quantite: existant.quantite, unite: existant.unite }, { quantite: ajout.quantite, unite: ajout.unite });
  const supabase = await creerClientServeur();
  const { error } = await supabase
    .from("placard")
    .update(somme === null ? { quantite: ajout.quantite, unite: ajout.unite } : { quantite: somme })
    .eq("utilisateur_id", utilisateurId)
    .eq("nom", existant.nom);
  if (error) console.error("Mise à jour du placard impossible :", error.message);
}

// Corrige la quantité d'un article (vide = « j'en ai, sans savoir combien »).
export async function changerQuantite(nom: string, form: FormData) {
  const profil = await utilisateur();
  const { quantite, unite } = lireQuantite(form);
  const supabase = await creerClientServeur();
  const { error } = await supabase
    .from("placard")
    .update({ quantite, unite })
    .eq("utilisateur_id", profil.id)
    .eq("nom", nom);
  if (error) console.error("Changement de quantité impossible :", error.message);
  rafraichir();
}

export async function retirerDuPlacard(nom: string) {
  const profil = await utilisateur();
  const supabase = await creerClientServeur();
  const { error } = await supabase.from("placard").delete().eq("utilisateur_id", profil.id).eq("nom", nom);
  if (error) console.error("Retrait du placard impossible :", error.message);
  rafraichir();
}

type Achat = { nom: string; quantite: number | null; unite: string | null };

// « J'ai fait mes courses » : range d'un coup les articles achetés qui se conservent,
// en ajoutant les quantités à ce qu'il y avait déjà.
export async function rangerAuPlacard(achats: Achat[]): Promise<number> {
  const profil = await utilisateur();
  const placard = await monPlacard(profil.id);
  const parNom = new Map(placard.map((a) => [normaliserNom(a.nom), a]));
  const supabase = await creerClientServeur();
  let ranges = 0;
  const nouveaux: Achat[] = [];

  for (const achat of achats.slice(0, 200)) {
    const nom = achat.nom.trim().slice(0, 80);
    if (!nom) continue;
    const quantite = typeof achat.quantite === "number" && achat.quantite > 0 ? achat.quantite : null;
    const unite = typeof achat.unite === "string" ? achat.unite.slice(0, 20) : null;
    const existant = parNom.get(normaliserNom(nom));
    if (existant) {
      if (quantite !== null && existant.quantite !== null) {
        await mettreAJour(profil.id, existant, { quantite, unite });
        ranges++;
      }
    } else if (!nouveaux.some((n) => normaliserNom(n.nom) === normaliserNom(nom))) {
      nouveaux.push({ nom, quantite, unite });
    }
  }

  if (nouveaux.length > 0) {
    const { error } = await supabase
      .from("placard")
      .upsert(
        nouveaux.map((n) => ({ utilisateur_id: profil.id, ...n })),
        { ignoreDuplicates: true },
      );
    if (error) console.error("Rangement au placard impossible :", error.message);
    else ranges += nouveaux.length;
  }
  rafraichir();
  return ranges;
}
