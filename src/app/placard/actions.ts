"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { monPlacard, normaliserNom } from "@/lib/placard";
import { profilConnecte } from "@/lib/profil";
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

export async function ajouterAuPlacard(nomDirect: string | null, form?: FormData) {
  const profil = await utilisateur();
  const nom = (nomDirect ?? String(form?.get("nom") ?? "")).trim().slice(0, 80);
  if (!nom) return;
  const cle = normaliserNom(nom);

  // Déjà au placard (même écrit autrement) : rien à faire.
  if ((await monPlacard(profil.id)).some((n) => normaliserNom(n) === cle)) return;
  // On reprend l'orthographe d'un ingrédient connu, pour qu'il soit reconnu dans les courses.
  const connu = (await tousLesIngredients()).find((i) => normaliserNom(i.nom) === cle);
  const premiereLettre = connu?.nom ?? nom.charAt(0).toUpperCase() + nom.slice(1);

  const supabase = await creerClientServeur();
  const { error } = await supabase
    .from("placard")
    .upsert({ utilisateur_id: profil.id, nom: premiereLettre }, { ignoreDuplicates: true });
  if (error) console.error("Ajout au placard impossible :", error.message);
  rafraichir();
}

export async function retirerDuPlacard(nom: string) {
  const profil = await utilisateur();
  const supabase = await creerClientServeur();
  const { error } = await supabase.from("placard").delete().eq("utilisateur_id", profil.id).eq("nom", nom);
  if (error) console.error("Retrait du placard impossible :", error.message);
  rafraichir();
}

// « J'ai fait mes courses » : range d'un coup les articles achetés qui se conservent.
export async function rangerAuPlacard(noms: string[]): Promise<number> {
  const profil = await utilisateur();
  const deja = new Set((await monPlacard(profil.id)).map(normaliserNom));
  const nouveaux = [...new Set(noms.map((n) => n.trim().slice(0, 80)).filter(Boolean))].filter(
    (n) => !deja.has(normaliserNom(n)),
  );
  if (nouveaux.length === 0) return 0;

  const supabase = await creerClientServeur();
  const { error } = await supabase
    .from("placard")
    .upsert(
      nouveaux.map((nom) => ({ utilisateur_id: profil.id, nom })),
      { ignoreDuplicates: true },
    );
  if (error) {
    console.error("Rangement au placard impossible :", error.message);
    return 0;
  }
  rafraichir();
  return nouveaux.length;
}
