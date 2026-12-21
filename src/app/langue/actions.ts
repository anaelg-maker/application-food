"use server";

import { revalidatePath } from "next/cache";
import { cookies } from "next/headers";
import { COOKIE_LANGUE, estLangue } from "@/i18n/langues";
import { profilConnecte } from "@/lib/profil";
import { creerClientServeur } from "@/lib/supabase/server";

// Change la langue de l'appli : gardée sur cet appareil (cookie, 1 an) et dans le profil
// (pour les notifications, et pour la retrouver en se connectant ailleurs).
export async function changerLangue(langue: string) {
  if (!estLangue(langue)) return;
  (await cookies()).set(COOKIE_LANGUE, langue, { path: "/", maxAge: 60 * 60 * 24 * 365, sameSite: "lax" });

  const profil = await profilConnecte();
  if (profil) {
    const supabase = await creerClientServeur();
    const { error } = await supabase.from("profils").update({ langue }).eq("id", profil.id);
    if (error) console.error("Langue non enregistrée dans le profil :", error.message);
  }
  revalidatePath("/", "layout");
}
