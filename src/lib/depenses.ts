import "server-only";
import { cache } from "react";
import { lundiDeLaSemaine } from "./semaine";
import { supabaseEstConfigure } from "./supabase/config";
import { creerClientServeur } from "./supabase/server";

export type Depense = { id: string; montant: number; achete_le: string; magasin: string | null; source: "saisie" | "ticket" };
export type BilanDepenses = { semaine: number; mois: number; dernieres: Depense[] };

const aujourdhui = () => new Date().toLocaleDateString("fr-CA", { timeZone: "Europe/Paris" });

// Ce que la personne a dépensé en courses cette semaine (depuis lundi) et ce mois-ci.
export const mesDepenses = cache(async (utilisateurId: string): Promise<BilanDepenses> => {
  const vide = { semaine: 0, mois: 0, dernieres: [] };
  if (!supabaseEstConfigure) return vide;
  const lundi = lundiDeLaSemaine();
  const debutMois = `${aujourdhui().slice(0, 7)}-01`;
  const depuis = lundi < debutMois ? lundi : debutMois;

  const supabase = await creerClientServeur();
  const { data, error } = await supabase
    .from("depenses")
    .select("id, montant, achete_le, magasin, source")
    .eq("utilisateur_id", utilisateurId)
    .gte("achete_le", depuis)
    .order("achete_le", { ascending: false })
    .order("cree_le", { ascending: false });
  if (error || !data) return vide;

  const depenses = data.map((d) => ({ ...d, montant: Number(d.montant) })) as Depense[];
  const somme = (liste: Depense[]) => Math.round(liste.reduce((s, d) => s + d.montant, 0) * 100) / 100;
  return {
    semaine: somme(depenses.filter((d) => d.achete_le >= lundi)),
    mois: somme(depenses.filter((d) => d.achete_le >= debutMois)),
    dernieres: depenses.slice(0, 8),
  };
});
