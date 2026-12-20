"use server";

import { revalidatePath, updateTag } from "next/cache";
import { redirect } from "next/navigation";
import { profilConnecte } from "@/lib/profil";
import { supabaseEstConfigure } from "@/lib/supabase/config";
import { creerClientServeur } from "@/lib/supabase/server";

async function connecte(slug: string) {
  if (!supabaseEstConfigure) redirect(`/recettes/${slug}`);
  const profil = await profilConnecte();
  if (!profil) redirect(`/connexion?suite=${encodeURIComponent(`/recettes/${slug}`)}`);
  return profil;
}

const rafraichir = (slug: string) => {
  revalidatePath(`/recettes/${slug}`);
  revalidatePath("/");
};

export async function basculerFavori(slug: string, estFavori: boolean) {
  const profil = await connecte(slug);
  const supabase = await creerClientServeur();
  const { error } = estFavori
    ? await supabase.from("favoris").delete().eq("utilisateur_id", profil.id).eq("recette_slug", slug)
    : await supabase
        .from("favoris")
        .upsert({ utilisateur_id: profil.id, recette_slug: slug }, { ignoreDuplicates: true });
  if (error) console.error("Favori impossible :", error.message);
  rafraichir(slug);
}

export async function direFaite(slug: string) {
  const profil = await connecte(slug);
  const supabase = await creerClientServeur();
  const { error } = await supabase
    .from("recettes_faites")
    .upsert({ utilisateur_id: profil.id, recette_slug: slug }, { ignoreDuplicates: true });
  if (error) console.error("Recette faite impossible :", error.message);
  rafraichir(slug);
}

export async function noter(slug: string, note: number) {
  const profil = await connecte(slug);
  if (!Number.isInteger(note) || note < 1 || note > 5) return;
  const supabase = await creerClientServeur();
  const { error } = await supabase
    .from("notes")
    .upsert({ utilisateur_id: profil.id, recette_slug: slug, note, mise_le: new Date().toISOString() });
  if (error) console.error("Note impossible :", error.message);
  updateTag("notes");
  rafraichir(slug);
}
