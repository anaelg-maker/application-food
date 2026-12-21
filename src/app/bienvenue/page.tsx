import { redirect } from "next/navigation";
import { ParcoursBienvenue } from "@/components/parcours-bienvenue";
import { profilConnecte } from "@/lib/profil";
import { titreTraduit } from "@/i18n/serveur";

export const dynamic = "force-dynamic";
export const generateMetadata = titreTraduit("Bienvenue");

export default async function PageBienvenue() {
  const profil = await profilConnecte();
  if (!profil) redirect("/connexion?suite=/bienvenue");
  return <ParcoursBienvenue profil={profil} />;
}
