"use server";

import { EQUIPEMENTS, type Equipement } from "@/lib/equipement";
import { COOKIE_LANGUE, estLangue, tt } from "@/i18n/langues";
import { langueActuelle } from "@/i18n/serveur";
import { cookies, headers } from "next/headers";
import { redirect } from "next/navigation";
import { revalidatePath } from "next/cache";
import { LISTE_ALLERGENES, type Allergene } from "@/lib/allergenes";
import { OBJECTIFS, ORIGINES, RESTRICTIONS, type Objectif, type Restriction } from "@/lib/libelles";
import { supabaseEstConfigure } from "@/lib/supabase/config";
import { COOKIE_PUB, etiquetteValide } from "@/lib/pubs";
import { creerClientServeur } from "@/lib/supabase/server";

export type EtatFormulaire = { erreur?: string; message?: string };

const NON_CONFIGURE: EtatFormulaire = {
  erreur: "Les comptes ne sont pas encore branchés : il faut d'abord connecter Supabase (voir le README).",
};

// Traduit les erreurs Supabase les plus courantes.
function traduire(message: string) {
  if (message.includes("Invalid login credentials")) return tt("E-mail ou mot de passe incorrect.");
  if (message.includes("already registered")) return tt("Un compte existe déjà avec cet e-mail. Connecte-toi.");
  if (message.includes("Email not confirmed")) return tt("Confirme d'abord ton e-mail grâce au lien reçu.");
  if (message.includes("Password should be")) return tt("Le mot de passe doit faire au moins 8 caractères.");
  if (message.includes("rate limit")) return tt("Trop de tentatives. Réessaie dans quelques minutes.");
  if (message.includes("security purposes")) return tt("Attends une minute avant de redemander l'e-mail.");
  return tt("Une erreur est survenue. Réessaie.");
}

export async function inscrire(_: EtatFormulaire, form: FormData): Promise<EtatFormulaire> {
  if (!supabaseEstConfigure) return NON_CONFIGURE;

  const prenom = String(form.get("prenom") ?? "").trim().slice(0, 60);
  const email = String(form.get("email") ?? "").trim();
  const motDePasse = String(form.get("mot_de_passe") ?? "");
  if (motDePasse.length < 8) return { erreur: "Le mot de passe doit faire au moins 8 caractères." };

  const origine = (await headers()).get("origin") ?? "";
  // Venu d'une pub ? L'étiquette (ex. « fb-parents ») est gardée avec l'inscription, chez nous seulement.
  const pot = await cookies();
  const de = etiquetteValide(pot.get(COOKIE_PUB)?.value);
  const supabase = await creerClientServeur();
  const { data, error } = await supabase.auth.signUp({
    email,
    password: motDePasse,
    options: {
      data: de ? { prenom, de } : { prenom },
      // Utilisé par le modèle d'e-mail par défaut. Le modèle conseillé dans le README
      // passe par /auth/confirm, qui marche aussi si on ouvre le lien dans un autre navigateur.
      emailRedirectTo: `${origine}/auth/callback?suite=${encodeURIComponent("/bienvenue")}`,
    },
  });
  if (error) return { erreur: traduire(error.message) };
  if (de) pot.delete(COOKIE_PUB);

  // E-mail déjà utilisé : Supabase renvoie un faux compte sans identité, et n'envoie aucun mail.
  if (data.user && data.user.identities?.length === 0) {
    return { erreur: "Un compte existe déjà avec cet e-mail. Connecte-toi." };
  }

  // Si Supabase demande de confirmer l'e-mail, il n'y a pas encore de session :
  // on passe sur une vraie page « Va voir tes e-mails » (l'adresse reste dans un cookie d'une heure).
  if (!data.session) {
    pot.set(COOKIE_INSCRIT, email, { httpOnly: true, sameSite: "lax", secure: true, path: "/", maxAge: 3600 });
    redirect("/inscription/email");
  }
  redirect("/bienvenue");
}

const COOKIE_INSCRIT = "yummizy-inscrit";

export async function emailEnAttente(): Promise<string | null> {
  return (await cookies()).get(COOKIE_INSCRIT)?.value ?? null;
}

// « Je n'ai rien reçu » : renvoie l'e-mail d'activation à l'adresse de l'inscription.
export async function renvoyerEmailActivation(_: EtatFormulaire): Promise<EtatFormulaire> {
  if (!supabaseEstConfigure) return NON_CONFIGURE;
  const email = await emailEnAttente();
  if (!email) return { erreur: "On ne retrouve plus ton adresse. Recommence l'inscription, ou connecte-toi si ton compte est déjà activé." };
  const origine = (await headers()).get("origin") ?? "";
  const supabase = await creerClientServeur();
  const { error } = await supabase.auth.resend({
    type: "signup",
    email,
    options: { emailRedirectTo: `${origine}/auth/callback?suite=${encodeURIComponent("/bienvenue")}` },
  });
  if (error) return { erreur: traduire(error.message) };
  return { message: tt("C'est renvoyé ! Regarde aussi dans tes spams.") };
}

export async function connecter(_: EtatFormulaire, form: FormData): Promise<EtatFormulaire> {
  if (!supabaseEstConfigure) return NON_CONFIGURE;

  const supabase = await creerClientServeur();
  const { data: session, error } = await supabase.auth.signInWithPassword({
    email: String(form.get("email") ?? "").trim(),
    password: String(form.get("mot_de_passe") ?? ""),
  });
  // Compte pas encore activé : on l'envoie sur la page qui explique quoi faire (et permet de renvoyer l'e-mail).
  if (error?.message.includes("Email not confirmed")) {
    (await cookies()).set(COOKIE_INSCRIT, String(form.get("email") ?? "").trim(), { httpOnly: true, sameSite: "lax", secure: true, path: "/", maxAge: 3600 });
    redirect("/inscription/email");
  }
  if (error) return { erreur: traduire(error.message) };

  // On retrouve la langue choisie sur un autre appareil.
  const { data: profil } = await supabase.from("profils").select("langue").eq("id", session.user.id).maybeSingle();
  if (estLangue(profil?.langue)) {
    (await cookies()).set(COOKIE_LANGUE, profil.langue, { path: "/", maxAge: 60 * 60 * 24 * 365, sameSite: "lax" });
  }

  const suite = String(form.get("suite") ?? "/");
  revalidatePath("/", "layout");
  redirect(suite.startsWith("/") && !suite.startsWith("//") ? suite : "/");
}

// Mot de passe oublié : Supabase envoie un e-mail avec un lien de réinitialisation.
// Même réponse que le compte existe ou non, pour ne pas révéler qui est inscrit.
export async function demanderNouveauMotDePasse(_: EtatFormulaire, form: FormData): Promise<EtatFormulaire> {
  if (!supabaseEstConfigure) return NON_CONFIGURE;
  const email = String(form.get("email") ?? "").trim();
  if (!email.includes("@")) return { erreur: tt("Indique l'e-mail de ton compte.") };

  const origine = (await headers()).get("origin") ?? "";
  const supabase = await creerClientServeur();
  const { error } = await supabase.auth.resetPasswordForEmail(email, {
    // Modèle d'e-mail par défaut. Le modèle conseillé (supabase/templates/reinitialisation.html)
    // passe par /auth/confirm et marche aussi si le lien est ouvert sur un autre appareil.
    redirectTo: `${origine}/auth/callback?suite=${encodeURIComponent("/mot-de-passe/nouveau")}`,
  });
  if (error?.message.includes("rate limit")) return { erreur: traduire(error.message) };
  return {
    message: tt("Si un compte existe avec cet e-mail, tu vas recevoir un lien pour choisir un nouveau mot de passe. Tu ne le vois pas ? Regarde dans tes spams (courrier indésirable) : il y arrive parfois."),
  };
}

// Nouveau mot de passe, une fois le lien de l'e-mail ouvert (la session est alors ouverte).
export async function choisirNouveauMotDePasse(_: EtatFormulaire, form: FormData): Promise<EtatFormulaire> {
  if (!supabaseEstConfigure) return NON_CONFIGURE;
  const motDePasse = String(form.get("mot_de_passe") ?? "");
  if (motDePasse.length < 8) return { erreur: tt("Le mot de passe doit faire au moins 8 caractères.") };
  if (motDePasse !== String(form.get("confirmation") ?? "")) {
    return { erreur: tt("Les deux mots de passe ne sont pas identiques.") };
  }

  const supabase = await creerClientServeur();
  const { data: auth } = await supabase.auth.getUser();
  if (!auth.user) return { erreur: tt("Ce lien a expiré. Redemande un e-mail depuis « Mot de passe oublié ».") };
  const { error } = await supabase.auth.updateUser({ password: motDePasse });
  if (error) {
    if (error.message.includes("different from the old")) {
      return { erreur: tt("Choisis un mot de passe différent de l'ancien.") };
    }
    return { erreur: traduire(error.message) };
  }
  revalidatePath("/", "layout");
  redirect("/profil?mot_de_passe=1");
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
  const restrictions = form
    .getAll("regimes")
    .map(String)
    .filter((r): r is Restriction => (RESTRICTIONS as readonly string[]).includes(r));
  const objectifTexte = String(form.get("objectif") ?? "");
  const objectif = (OBJECTIFS as readonly string[]).includes(objectifTexte) ? (objectifTexte as Objectif) : null;

  // RGPD : le régime n'est gardé qu'avec un consentement explicite.
  const consentement = form.get("consentement_regimes") === "oui";
  if (restrictions.length > 0 && !consentement) {
    return {
      erreur: "Pour enregistrer ton régime, coche la case d'accord juste en dessous. Sinon, décoche les régimes.",
    };
  }
  const allergies = form
    .getAll("allergies")
    .map(String)
    .filter((a): a is Allergene => (LISTE_ALLERGENES as string[]).includes(a));
  const consentementAllergies = form.get("consentement_allergies") === "oui";
  if (allergies.length > 0 && !consentementAllergies) {
    return {
      erreur: "Pour enregistrer tes allergies, coche la case d'accord juste en dessous. Sinon, décoche les allergies.",
    };
  }
  const alimentsEvites = [
    ...new Set(
      String(form.get("aliments_evites") ?? "")
        .split(/[,;\n]/)
        .map((a) => a.trim().slice(0, 40))
        .filter((a) => a.length > 1),
    ),
  ].slice(0, 30);
  const cuisinesPreferees = form
    .getAll("cuisines")
    .map(String)
    .filter((c) => c in ORIGINES)
    .slice(0, 20);

  // Appareils : seulement si le formulaire les contient (le parcours de bienvenue ne les demande pas).
  const equipements = form.has("equipements_formulaire")
    ? form
        .getAll("equipements")
        .map(String)
        .filter((e): e is Equipement => (EQUIPEMENTS as readonly string[]).includes(e))
    : undefined;

  // On garde la date du premier accord, lue en base (jamais envoyée par le navigateur).
  const { data: actuel } = await supabase
    .from("profils")
    .select("regimes_consentement_le, allergies_consentement_le")
    .eq("id", auth.user.id)
    .maybeSingle();

  const { data: lignes, error } = await supabase
    .from("profils")
    .upsert({
      id: auth.user.id,
      prenom: String(form.get("prenom") ?? "").trim().slice(0, 60) || null,
      nb_personnes: Math.min(12, Math.max(1, Math.round(nbPersonnes) || 1)),
      budget_hebdo_euros: budget,
      regimes: consentement ? restrictions : [],
      regimes_consentement_le: consentement
        ? (actuel?.regimes_consentement_le ?? new Date().toISOString())
        : null,
      objectif,
      allergies: consentementAllergies ? allergies : [],
      allergies_consentement_le: consentementAllergies
        ? (actuel?.allergies_consentement_le ?? new Date().toISOString())
        : null,
      aliments_evites: alimentsEvites,
      cuisines_preferees: cuisinesPreferees,
      prefere_bio: form.get("bio") === "oui",
      ...(equipements ? { equipements } : {}),
      langue: await langueActuelle(),
    })
    .select("id");

  if (error || !lignes?.length) {
    console.error("Profil non enregistré :", error?.message ?? "aucune ligne");
    return { erreur: "Impossible d'enregistrer ton profil. Réessaie." };
  }
  revalidatePath("/", "layout");
  return { message: "C'est enregistré. Tes recettes sont maintenant adaptées." };
}

// Parcours de bienvenue après l'inscription : mêmes règles que le profil, puis on continue.
export async function enregistrerParcours(etat: EtatFormulaire, form: FormData): Promise<EtatFormulaire> {
  const resultat = await enregistrerProfil(etat, form);
  if (resultat.erreur) return resultat;
  const suite = String(form.get("suite") ?? "/");
  redirect(suite === "/magasin" ? "/magasin" : "/");
}

export async function supprimerCompte(_: EtatFormulaire, form: FormData): Promise<EtatFormulaire> {
  if (!supabaseEstConfigure) return NON_CONFIGURE;
  if (String(form.get("confirmation") ?? "").trim().toUpperCase() !== "SUPPRIMER") {
    return { erreur: "Écris SUPPRIMER dans la case pour confirmer." };
  }

  const supabase = await creerClientServeur();
  const { error } = await supabase.rpc("supprimer_mon_compte");
  if (error) {
    console.error("Suppression du compte impossible :", error.message);
    return { erreur: "La suppression n'a pas marché. Réessaie ou écris-nous." };
  }
  await supabase.auth.signOut();
  revalidatePath("/", "layout");
  redirect("/?compte=supprime");
}

// « Continuer avec Google » : Supabase renvoie l'adresse de la page Google, puis revient sur /auth/callback.
export async function continuerAvecGoogle(form: FormData) {
  if (!supabaseEstConfigure) return;
  const suite = String(form.get("suite") ?? "/");
  const origine = (await headers()).get("origin") ?? "";
  const supabase = await creerClientServeur();
  const { data, error } = await supabase.auth.signInWithOAuth({
    provider: "google",
    options: { redirectTo: `${origine}/auth/callback?suite=${encodeURIComponent(suite.startsWith("/") && !suite.startsWith("//") ? suite : "/")}` },
  });
  redirect(error || !data.url ? "/connexion?erreur=google" : data.url);
}
