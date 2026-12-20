// Conversions simples pour comparer et additionner des quantités.
// g et kg vont ensemble, ml, cl et l aussi ; les autres unités restent telles quelles.
const VERS_BASE: Record<string, [string, number]> = {
  g: ["g", 1],
  kg: ["g", 1000],
  ml: ["ml", 1],
  cl: ["ml", 10],
  l: ["ml", 1000],
};

export type Quantite = { quantite: number; unite: string | null };

const uniteDeBase = (unite: string | null) => {
  const u = (unite ?? "pièce").trim().toLowerCase();
  return VERS_BASE[u] ?? [u === "" ? "pièce" : u, 1];
};

export function enBase(q: Quantite): { valeur: number; base: string } {
  const [base, facteur] = uniteDeBase(q.unite);
  return { valeur: q.quantite * facteur, base };
}

export const compatibles = (a: string | null, b: string | null) => uniteDeBase(a)[0] === uniteDeBase(b)[0];

// Exprime une valeur de base dans l'unité voulue.
export function depuisBase(valeur: number, unite: string | null) {
  const [, facteur] = uniteDeBase(unite);
  return Math.round((valeur / facteur) * 100) / 100;
}

// a + b, dans l'unité de a. null si les unités ne vont pas ensemble.
export function additionner(a: Quantite, b: Quantite): number | null {
  if (!compatibles(a.unite, b.unite)) return null;
  return depuisBase(enBase(a).valeur + enBase(b).valeur, a.unite);
}

// a − b, dans l'unité de a. null si les unités ne vont pas ensemble.
export function soustraire(a: Quantite, b: Quantite): number | null {
  if (!compatibles(a.unite, b.unite)) return null;
  return depuisBase(enBase(a).valeur - enBase(b).valeur, a.unite);
}

export const UNITES_PLACARD = ["g", "kg", "ml", "cl", "l", "pièce", "sachet", "boîte", "pot"];
