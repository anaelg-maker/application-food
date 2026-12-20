import "server-only";
import { RESTRICTIONS, type Objectif, type Restriction } from "./libelles";
import { supabaseEstConfigure } from "./supabase/config";
import { creerClientServeur } from "./supabase/server";

export type Profil = {
  id: string;
  email: string;
  prenom: string | null;
  nb_personnes: number;
  budget_hebdo_euros: number | null;
  regimes: Restriction[];
  regimes_consentement_le: string | null;
  objectif: Objectif | null;
  code_postal: string | null;
};

// Renvoie le profil de la personne connectée, ou null si personne n'est connecté.
export async function profilConnecte(): Promise<Profil | null> {
  if (!supabaseEstConfigure) return null;
  const supabase = await creerClientServeur();

  const { data: auth } = await supabase.auth.getUser();
  if (!auth.user) return null;

  const { data, error } = await supabase
    .from("profils")
    .select("id, prenom, nb_personnes, budget_hebdo_euros, regimes, regimes_consentement_le, objectif, code_postal")
    .eq("id", auth.user.id)
    .maybeSingle();
  // Pas de ligne : le profil sera créé au premier enregistrement.
  if (error) console.error("Lecture du profil impossible :", error.message);

  return {
    id: auth.user.id,
    email: auth.user.email ?? "",
    prenom: data?.prenom ?? null,
    nb_personnes: data?.nb_personnes ?? 1,
    budget_hebdo_euros: data?.budget_hebdo_euros == null ? null : Number(data.budget_hebdo_euros),
    regimes: ((data?.regimes ?? []) as string[]).filter((r): r is Restriction =>
      (RESTRICTIONS as readonly string[]).includes(r),
    ),
    regimes_consentement_le: data?.regimes_consentement_le ?? null,
    objectif: (data?.objectif ?? null) as Objectif | null,
    code_postal: data?.code_postal ?? null,
  };
}
