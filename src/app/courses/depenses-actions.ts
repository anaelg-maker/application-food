"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { tt } from "@/i18n/langues";
import { iaDisponible } from "@/lib/import-recette";
import { lireTicket } from "@/lib/lire-ticket";
import { profilConnecte } from "@/lib/profil";
import { creerClientServeur } from "@/lib/supabase/server";

export type EtatDepense = { erreur?: string; message?: string; montant?: number };

const TICKETS_PAR_JOUR = 10;
const TYPES_IMAGE = ["image/jpeg", "image/png", "image/webp", "image/gif"] as const;
const aujourdhui = () => new Date().toLocaleDateString("fr-CA", { timeZone: "Europe/Paris" });

// Date valide, pas dans le futur ni plus vieille que 3 mois : sinon aujourd'hui.
function dateAchat(texte: string | null | undefined) {
  const jour = aujourdhui();
  if (!texte || !/^\d{4}-\d{2}-\d{2}$/.test(texte) || Number.isNaN(Date.parse(texte))) return jour;
  const limite = new Date(Date.now() - 92 * 24 * 3600 * 1000).toISOString().slice(0, 10);
  return texte > jour || texte < limite ? jour : texte;
}

function rafraichir() {
  revalidatePath("/courses");
  revalidatePath("/semaine");
}

export async function ajouterDepense(_: EtatDepense, form: FormData): Promise<EtatDepense> {
  const profil = await profilConnecte();
  if (!profil) redirect("/connexion?suite=/courses");
  const supabase = await creerClientServeur();

  const photo = form.get("ticket");
  if (photo instanceof File && photo.size > 0) {
    if (!iaDisponible()) return { erreur: tt("La lecture des tickets n'est pas encore activée. Tape le montant à la place.") };
    if (!TYPES_IMAGE.includes(photo.type as (typeof TYPES_IMAGE)[number])) {
      return { erreur: tt("Envoie une photo en JPEG, PNG ou WebP.") };
    }
    if (photo.size > 3.5 * 1024 * 1024) return { erreur: tt("Photo trop lourde (3 Mo maximum).") };
    const depuis = new Date(Date.now() - 24 * 3600 * 1000).toISOString();
    const { count } = await supabase
      .from("depenses")
      .select("id", { count: "exact", head: true })
      .eq("utilisateur_id", profil.id)
      .eq("source", "ticket")
      .gte("cree_le", depuis);
    if ((count ?? 0) >= TICKETS_PAR_JOUR) {
      return { erreur: tt("Tu as déjà envoyé 10 tickets aujourd'hui. Tape le montant à la place.") };
    }

    let ticket;
    try {
      ticket = await lireTicket(
        photo.type as (typeof TYPES_IMAGE)[number],
        Buffer.from(await photo.arrayBuffer()).toString("base64"),
      );
    } catch (e) {
      console.error("Lecture du ticket impossible :", e);
      return { erreur: tt("L'IA n'a pas réussi à lire ton ticket. Réessaie, ou tape le montant.") };
    }
    const total = ticket?.total_euros;
    if (!ticket?.est_un_ticket || !total || total <= 0 || total >= 10000) {
      return { erreur: tt("Je n'arrive pas à lire le total. Prends le bas du ticket bien à plat, ou tape le montant.") };
    }
    const { error } = await supabase.from("depenses").insert({
      utilisateur_id: profil.id,
      montant: Math.round(total * 100) / 100,
      achete_le: dateAchat(ticket.date),
      magasin: ticket.magasin?.slice(0, 120) || profil.magasin?.nom || null,
      source: "ticket",
    });
    if (error) return { erreur: tt("Impossible d'enregistrer. Réessaie.") };
    rafraichir();
    return { message: tt("Ticket lu : {montant} ajoutés à tes dépenses."), montant: total };
  }

  const montant = Number(String(form.get("montant") ?? "").replace(",", ".").replace(/[^\d.]/g, ""));
  if (!montant || montant <= 0 || montant >= 10000) return { erreur: tt("Indique le montant de tes courses, par exemple 42,50.") };
  const { error } = await supabase.from("depenses").insert({
    utilisateur_id: profil.id,
    montant: Math.round(montant * 100) / 100,
    achete_le: dateAchat(String(form.get("date") ?? "")),
    magasin: profil.magasin?.nom ?? null,
    source: "saisie",
  });
  if (error) return { erreur: tt("Impossible d'enregistrer. Réessaie.") };
  rafraichir();
  return { message: tt("{montant} ajoutés à tes dépenses."), montant };
}

export async function supprimerDepense(form: FormData) {
  const profil = await profilConnecte();
  if (!profil) redirect("/connexion?suite=/courses");
  const supabase = await creerClientServeur();
  await supabase.from("depenses").delete().eq("id", String(form.get("id") ?? "")).eq("utilisateur_id", profil.id);
  rafraichir();
}
