"use server";

import { headers } from "next/headers";
import { redirect } from "next/navigation";
import { revalidatePath } from "next/cache";
import { LISTE_REGIMES, type Regime } from "@/lib/libelles";
import { supabaseEstConfigure } from "@/lib/supabase/config";
import { creerClientServeur } from "@/lib/supabase/server";

export type EtatFormulaire = { erreur?: string; message?: string };

const NON_CONFIGURE: EtatFormulaire = {
  erreur: "Les comptes ne sont pas encore branchés : il faut d'abord connecter Supabase (voir le README).",
};

// Traduit les erreurs Supabase les plus courantes.
function traduire(message: string) {
  if (message.includes("Invalid login credentials")) return "E-mail ou mot de passe incorrect.";
  if (message.includes("already registered")) return "Un compte existe déjà avec cet e-mail. Connecte-toi.";
  if (message.includes("Email not confirmed")) return "Confirme d'abord ton e-mail grâce au lien reçu.";
  if (message.includes("Password should be")) return "Le mot de passe doit faire au moins 8 caractères.";
  if (message.includes("rate limit")) return "Trop de tentatives. Réessaie dans quelques minutes.";
  return "Une erreur est survenue. Réessaie.";
}

export async function inscrire(_: EtatFormulaire, form: FormData): Promise<EtatFormulaire> {
  if (!supabaseEstConfigure) return NON_CONFIGURE;

  const prenom = String(form.get("prenom") ?? "").trim().slice(0, 60);
  const email = String(form.get("email") ?? "").trim();
  const motDePasse = String(form.get("mot_de_passe") ?? "");
  if (motDePasse.length < 8) return { erreur: "Le mot de passe doit faire au moins 8 caractères." };

  const origine = (await headers()).get("origin") ?? "";
  const supabase = await creerClientServeur();
  const { data, error } = await supabase.auth.signUp({
    email,
    password: motDePasse,
    options: {
      data: { prenom },
      emailRedirectTo: `${origine}/auth/callback?suite=${encodeURIComponent("/profil?bienvenue=1")}`,
    },
  });
  if (error) return { erreur: traduire(error.message) };

  // Si Supabase demande de confirmer l'e-mail, il n'y a pas encore de session.
  if (!data.session) {
    return { message: `C'est presque fini : clique sur le lien envoyé à ${email} pour activer ton compte.` };
  }
  redirect("/profil?bienvenue=1");
}

export async function connecter(_: EtatFormulaire, form: FormData): Promise<EtatFormulaire> {
  if (!supabaseEstConfigure) return NON_CONFIGURE;

  const supabase = await creerClientServeur();
  const { error } = await supabase.auth.signInWithPassword({
    email: String(form.get("email") ?? "").trim(),
    password: String(form.get("mot_de_passe") ?? ""),
  });
  if (error) return { erreur: traduire(error.message) };

  revalidatePath("/", "layout");
  redirect("/");
}

export async function deconnecter() {
  if (supabaseEstConfigure) {
    const supabase = await creerClientServeur();
    await supabase.auth.signOut();
  }
  revalidatePath("/", "layout");
  redirect("/");
}

export async function enregistrerProfil(_: EtatFormulaire, form: FormData): Promise<EtatFormulaire> {
  if (!supabaseEstConfigure) return NON_CONFIGURE;

  const supabase = await creerClientServeur();
  const { data: auth } = await supabase.auth.getUser();
  if (!auth.user) redirect("/connexion");

  const budgetTexte = String(form.get("budget") ?? "").replace(",", ".").trim();
  const budget = budgetTexte === "" ? null : Number(budgetTexte);
  if (budget !== null && (!Number.isFinite(budget) || budget < 0 || budget > 2000)) {
    return { erreur: "Le budget doit être un nombre entre 0 et 2 000 €." };
  }

  const nbPersonnes = Number(form.get("nb_personnes") ?? 1);
  const regimes = form
    .getAll("regimes")
    .map(String)
    .filter((r): r is Regime => (LISTE_REGIMES as string[]).includes(r));

  const { error } = await supabase
    .from("profils")
    .update({
      prenom: String(form.get("prenom") ?? "").trim().slice(0, 60) || null,
      nb_personnes: Math.min(12, Math.max(1, Math.round(nbPersonnes) || 1)),
      budget_hebdo_euros: budget,
      regimes,
    })
    .eq("id", auth.user.id);

  if (error) {
    console.error("Profil non enregistré :", error.message);
    return { erreur: "Impossible d'enregistrer ton profil. Réessaie." };
  }
  revalidatePath("/", "layout");
  return { message: "C'est enregistré. Tes recettes sont maintenant adaptées." };
}
