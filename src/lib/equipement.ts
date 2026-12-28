import { tt } from "@/i18n/langues";

// Appareils de cuisine que l'on peut cocher dans le profil.
export const EQUIPEMENTS = ["four", "micro_ondes", "air_fryer", "mixeur"] as const;
export type Equipement = (typeof EQUIPEMENTS)[number];

export const LIBELLES_EQUIPEMENT: Record<Equipement, string> = {
  four: tt("Four"),
  micro_ondes: tt("Micro-ondes"),
  air_fryer: tt("Air fryer"),
  mixeur: tt("Mixeur ou blender"),
};

const sansAccents = (texte: string) => texte.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();

// Ce dont la recette a besoin, lu dans ses étapes en français.
// « four éteint » (pâte qui pousse) et « sans four » ne comptent pas ; un robot « qui aide » non plus.
export function besoinsDe(titre: string, etapes: string[]) {
  const texte = sansAccents([titre, ...etapes].join(" "))
    .replace(/four eteint/g, "")
    .replace(/sans four/g, "");
  return {
    four: /\bfour\b|prechauff|enfourn/.test(texte),
    air_fryer: /air ?fryer|friteuse (a|sans) (air|huile)/.test(texte),
    micro_ondes: /micro-?ondes?/.test(texte),
    mixeur: /blender|mixeur|\bmix(e|er|ez|e-les|e-la)\b/.test(texte),
  };
}

export type Besoins = ReturnType<typeof besoinsDe>;

// Peut-on faire la recette avec ce qu'on a ? Sinon on la cache ; parfois on l'adapte avec une astuce.
// equipements = null : la personne n'a rien indiqué, on montre tout.
export function faisabilite(besoins: Besoins, equipements: Equipement[] | null): { faisable: boolean; astuces: string[] } {
  if (!equipements) return { faisable: true, astuces: [] };
  const a = (e: Equipement) => equipements.includes(e);
  const astuces: string[] = [];

  if (besoins.four && besoins.air_fryer) {
    // La recette propose déjà les deux cuissons.
    if (!a("four") && !a("air_fryer")) return { faisable: false, astuces };
  } else if (besoins.four && !a("four")) {
    if (!a("air_fryer")) return { faisable: false, astuces };
    astuces.push(
      tt("Pas de four ? Fais-la au air fryer, si le plat rentre dans le panier : environ 20 °C de moins et 20 % de temps en moins, en surveillant la fin."),
    );
  } else if (besoins.air_fryer && !a("air_fryer")) {
    if (!a("four")) return { faisable: false, astuces };
    astuces.push(tt("Pas d'air fryer ? Fais-la au four : environ 20 °C de plus et quelques minutes de plus."));
  }

  if (besoins.mixeur && !a("mixeur")) return { faisable: false, astuces };
  if (besoins.micro_ondes && !a("micro_ondes")) {
    astuces.push(tt("Pas de micro-ondes ? Fais-le à la casserole ou à la poêle, à feu doux."));
  }
  return { faisable: true, astuces };
}
