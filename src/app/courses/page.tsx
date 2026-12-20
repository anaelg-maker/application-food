import type { Metadata } from "next";
import { Bientot } from "@/components/bientot";

export const metadata: Metadata = { title: "Mes courses" };

export default function Page() {
  return <Bientot titre="Mes courses" texte="La liste de courses se remplira toute seule avec tes recettes de la semaine." />;
}
