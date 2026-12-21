"use server";

import { z } from "zod";
import { supabaseEstConfigure } from "@/lib/supabase/config";
import { creerClientServeur } from "@/lib/supabase/server";

const Appareil = z.object({
  jeton: z.string().min(10).max(4096),
  plateforme: z.enum(["android", "ios"]),
});

// Enregistre le téléphone de l'utilisateur connecté pour lui envoyer les rappels.
export async function enregistrerAppareil(jeton: string, plateforme: string): Promise<{ ok: boolean }> {
  const appareil = Appareil.safeParse({ jeton, plateforme });
  if (!supabaseEstConfigure || !appareil.success) return { ok: false };

  const supabase = await creerClientServeur();
  const { data } = await supabase.auth.getClaims();
  const utilisateurId = data?.claims.sub;
  if (!utilisateurId) return { ok: false };

  const { error } = await supabase
    .from("appareils_notifications")
    .upsert({ ...appareil.data, utilisateur_id: utilisateurId, vu_le: new Date().toISOString() });
  return { ok: !error };
}

// Arrête les rappels sur ce téléphone.
export async function retirerAppareil(jeton: string): Promise<{ ok: boolean }> {
  if (!supabaseEstConfigure || typeof jeton !== "string") return { ok: false };
  const supabase = await creerClientServeur();
  const { error } = await supabase.from("appareils_notifications").delete().eq("jeton", jeton);
  return { ok: !error };
}
