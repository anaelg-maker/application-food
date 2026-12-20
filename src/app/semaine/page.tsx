import type { Metadata } from "next";
import { Bientot } from "@/components/bientot";

export const metadata: Metadata = { title: "Ma semaine" };

export default function Page() {
  return <Bientot titre="Ma semaine" texte="Choisis tes recettes de la semaine, on calcule le budget pour toi." />;
}
