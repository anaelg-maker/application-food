"use server";

import { LANGUES } from "@/i18n/langues";
import { langueActuelle } from "@/i18n/serveur";
import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { extraireRecette, iaDisponible, lirePage, type SourceImport } from "@/lib/import-recette";
import { ORIGINES } from "@/lib/libelles";
import { profilConnecte } from "@/lib/profil";
import { creerClientServeur } from "@/lib/supabase/server";

export type EtatImport = { erreur?: string };

const IMPORTS_PAR_JOUR = 10;
const TYPES_IMAGE = ["image/jpeg", "image/png", "image/webp", "image/gif"] as const;

export async function importerRecette(_avant: EtatImport, form: FormData): Promise<EtatImport> {
  const profil = await profilConnecte();
  if (!profil) redirect("/connexion?suite=/mes-recettes");
  if (!iaDisponible()) return { erreur: "L'ajout par lien ou photo n'est pas encore activé. Reviens bientôt !" };

  const supabase = await creerClientServeur();
  const depuis = new Date(Date.now() - 24 * 3600 * 1000).toISOString();
  const { count } = await supabase
    .from("recettes_perso")
    .select("id", { count: "exact", head: true })
    .eq("utilisateur_id", profil.id)
    .gte("cree_le", depuis);
  if ((count ?? 0) >= IMPORTS_PAR_JOUR) {
    return { erreur: `Tu as ajouté ${IMPORTS_PAR_JOUR} recettes en 24 h : c'est le maximum pour l'instant. Réessaie demain.` };
  }

  const lien = String(form.get("lien") ?? "").trim();
  const photo = form.get("photo");
  let source: SourceImport;
  let sourceUrl: string | null = null;
  try {
    if (photo instanceof File && photo.size > 0) {
      if (!TYPES_IMAGE.includes(photo.type as (typeof TYPES_IMAGE)[number])) {
        return { erreur: "Envoie une photo en JPEG, PNG ou WebP." };
      }
      if (photo.size > 3.5 * 1024 * 1024) return { erreur: "Photo trop lourde (3 Mo maximum)." };
      source = {
        type: "image",
        mediaType: photo.type as (typeof TYPES_IMAGE)[number],
        base64: Buffer.from(await photo.arrayBuffer()).toString("base64"),
      };
    } else if (lien) {
      if (!/^https?:\/\//i.test(lien) || lien.length > 500) return { erreur: "Colle un lien qui commence par https://" };
      sourceUrl = lien;
      source = { type: "texte", contenu: await lirePage(lien) };
    } else {
      return { erreur: "Colle un lien ou choisis une photo." };
    }
  } catch (e) {
    console.error("Lecture de la source impossible :", e);
    return { erreur: "Impossible d'ouvrir ce lien. Vérifie-le, ou envoie plutôt une capture d'écran." };
  }

  let recette;
  try {
    const langue = await langueActuelle();
    recette = await extraireRecette(source, LANGUES[langue].nom);
  } catch (e) {
    console.error("Extraction IA impossible :", e);
    return { erreur: "L'IA n'a pas réussi à lire la recette. Réessaie dans un instant." };
  }
  if (!recette || !recette.est_une_recette || recette.ingredients.length === 0) {
    return { erreur: "Je n'ai pas trouvé de recette ici. Essaie avec une capture d'écran des ingrédients et des étapes." };
  }

  const borne = (n: number, min: number, max: number) => Math.min(max, Math.max(min, Math.round(n || 0)));
  const { data, error } = await supabase
    .from("recettes_perso")
    .insert({
      utilisateur_id: profil.id,
      titre: recette.titre.slice(0, 120) || "Ma recette",
      description: recette.description.slice(0, 400) || null,
      origine: recette.origine in ORIGINES ? recette.origine : null,
      difficulte: recette.difficulte,
      type_repas: recette.type_repas,
      temps_preparation_min: borne(recette.temps_preparation_min, 0, 1440),
      temps_cuisson_min: borne(recette.temps_cuisson_min, 0, 1440),
      portions: borne(recette.portions, 1, 50),
      ingredients: recette.ingredients.slice(0, 60).map((i) => ({
        nom: i.nom.slice(0, 80),
        quantite: i.quantite != null && i.quantite > 0 ? i.quantite : null,
        unite: i.unite?.slice(0, 20) ?? null,
        rayon: i.rayon,
      })),
      etapes: recette.etapes.slice(0, 40).map((e) => e.slice(0, 1000)),
      source_url: sourceUrl,
      credit_source: recette.createur?.slice(0, 120) ?? null,
    })
    .select("id")
    .single();
  if (error || !data) {
    console.error("Enregistrement de la recette perso impossible :", error?.message);
    return { erreur: "Impossible d'enregistrer la recette. Réessaie." };
  }
  revalidatePath("/mes-recettes");
  redirect(`/mes-recettes/${data.id}`);
}

export async function supprimerRecettePerso(id: string) {
  const profil = await profilConnecte();
  if (!profil) redirect("/connexion");
  const supabase = await creerClientServeur();
  const { error } = await supabase.from("recettes_perso").delete().eq("id", id).eq("utilisateur_id", profil.id);
  if (error) console.error("Suppression impossible :", error.message);
  revalidatePath("/mes-recettes");
  redirect("/mes-recettes");
}
