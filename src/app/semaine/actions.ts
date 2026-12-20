"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { profilConnecte } from "@/lib/profil";
import { lundiDeLaSemaine } from "@/lib/semaine";
import { supabaseEstConfigure } from "@/lib/supabase/config";
import { creerClientServeur } from "@/lib/supabase/server";

async function utilisateurOuConnexion(slug: string) {
  if (!supabaseEstConfigure) redirect("/semaine");
  const profil = await profilConnecte();
  if (!profil) redirect(`/connexion?suite=${encodeURIComponent(`/recettes/${slug}`)}`);
  return profil;
}

const rafraichir = (slug: string) => {
  revalidatePath("/semaine");
  revalidatePath(`/recettes/${slug}`);
};

export async function ajouterALaSemaine(slug: string) {
  const profil = await utilisateurOuConnexion(slug);
  const supabase = await creerClientServeur();
  const { error } = await supabase.from("semaine_recettes").upsert(
    {
      utilisateur_id: profil.id,
      semaine: lundiDeLaSemaine(),
      recette_slug: slug,
      portions: profil.nb_personnes,
    },
    { onConflict: "utilisateur_id,semaine,recette_slug", ignoreDuplicates: true },
  );
  if (error) console.error("Ajout à la semaine impossible :", error.message);
  rafraichir(slug);
}

export async function retirerDeLaSemaine(slug: string) {
  const profil = await utilisateurOuConnexion(slug);
  const supabase = await creerClientServeur();
  const { error } = await supabase
    .from("semaine_recettes")
    .delete()
    .eq("utilisateur_id", profil.id)
    .eq("semaine", lundiDeLaSemaine())
    .eq("recette_slug", slug);
  if (error) console.error("Retrait de la semaine impossible :", error.message);
  rafraichir(slug);
}

export async function changerPortions(slug: string, portions: number) {
  const profil = await utilisateurOuConnexion(slug);
  const valeur = Math.min(24, Math.max(1, Math.round(portions)));
  const supabase = await creerClientServeur();
  const { error } = await supabase
    .from("semaine_recettes")
    .update({ portions: valeur })
    .eq("utilisateur_id", profil.id)
    .eq("semaine", lundiDeLaSemaine())
    .eq("recette_slug", slug);
  if (error) console.error("Changement de portions impossible :", error.message);
  rafraichir(slug);
}
