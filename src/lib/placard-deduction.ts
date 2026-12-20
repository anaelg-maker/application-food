import "server-only";
import { revalidatePath } from "next/cache";
import { monPlacard, normaliserNom } from "./placard";
import { soustraire } from "./quantites";
import { creerClientServeur } from "./supabase/server";

// Après avoir cuisiné : enlève du placard ce que la recette a utilisé.
// Ce qui tombe à zéro sort du placard, pour revenir dans les prochaines courses.
export async function deduireDuPlacard(
  utilisateurId: string,
  utilises: { nom: string; quantite: number | null; unite: string | null }[],
): Promise<number> {
  const placard = await monPlacard(utilisateurId);
  const parNom = new Map(placard.map((a) => [normaliserNom(a.nom), a]));
  const supabase = await creerClientServeur();
  let n = 0;
  for (const u of utilises) {
    const p = parNom.get(normaliserNom(u.nom));
    if (!p || p.quantite === null || u.quantite === null) continue;
    const reste = soustraire({ quantite: p.quantite, unite: p.unite }, { quantite: u.quantite, unite: u.unite });
    if (reste === null) continue;
    const requete =
      reste <= 0
        ? supabase.from("placard").delete()
        : supabase.from("placard").update({ quantite: reste });
    const { error } = await requete.eq("utilisateur_id", utilisateurId).eq("nom", p.nom);
    if (error) console.error("Déduction du placard impossible :", error.message);
    else n++;
  }
  revalidatePath("/placard");
  revalidatePath("/courses");
  return n;
}
