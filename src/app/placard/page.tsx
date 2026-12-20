import type { Metadata } from "next";
import { Bientot } from "@/components/bientot";

export const metadata: Metadata = { title: "Mon placard" };

export default function Page() {
  return <Bientot titre="Mon placard" texte="Note ce que tu as déjà chez toi pour ne pas l'acheter deux fois." />;
}
