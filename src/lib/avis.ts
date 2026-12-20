import "server-only";
import { createClient } from "@supabase/supabase-js";
import { unstable_cache } from "next/cache";
import { cache } from "react";
import { supabaseEstConfigure, supabaseKey, supabaseUrl } from "./supabase/config";
import { creerClientServeur } from "./supabase/server";

export type NoteMoyenne = { moyenne: number; nombre: number };

// Moyennes des notes, les mêmes pour tout le monde : gardées 1 minute en mémoire.
const moyennesEnCache = unstable_cache(
  async (): Promise<Record<string, NoteMoyenne>> => {
    const supabase = createClient(supabaseUrl!, supabaseKey!, { auth: { persistSession: false } });
    const { data, error } = await supabase.rpc("notes_moyennes");
    if (error) {
      console.error("Lecture des notes impossible :", error.message);
      return {};
    }
    return Object.fromEntries(
      (data as { recette_slug: string; moyenne: number | string; nombre: number }[]).map((n) => [
        n.recette_slug,
        { moyenne: Number(n.moyenne), nombre: n.nombre },
      ]),
    );
  },
  ["notes-moyennes"],
  { revalidate: 60, tags: ["notes"] },
);

export const notesMoyennes = cache(async (): Promise<Record<string, NoteMoyenne>> => {
  if (!supabaseEstConfigure) return {};
  return moyennesEnCache();
});

async function slugsDe(table: "favoris" | "recettes_faites", utilisateurId: string): Promise<string[]> {
  if (!supabaseEstConfigure) return [];
  const supabase = await creerClientServeur();
  const { data, error } = await supabase.from(table).select("recette_slug").eq("utilisateur_id", utilisateurId);
  if (error) {
    console.error(`Lecture de ${table} impossible :`, error.message);
    return [];
  }
  return data.map((l) => l.recette_slug as string);
}

export const mesFavoris = cache((utilisateurId: string) => slugsDe("favoris", utilisateurId));
export const mesRecettesFaites = cache((utilisateurId: string) => slugsDe("recettes_faites", utilisateurId));

export const maNote = cache(async (utilisateurId: string, slug: string): Promise<number | null> => {
  if (!supabaseEstConfigure) return null;
  const supabase = await creerClientServeur();
  const { data } = await supabase
    .from("notes")
    .select("note")
    .eq("utilisateur_id", utilisateurId)
    .eq("recette_slug", slug)
    .maybeSingle();
  return data?.note ?? null;
});
