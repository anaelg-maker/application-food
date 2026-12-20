// Site drive de chaque enseigne (d'après le nom ou l'enseigne OpenStreetMap du magasin choisi).
// Aucune enseigne n'ouvre son panier aux applis tierces : on ouvre leur site, la liste est à copier.
const DRIVES: { motif: RegExp; nom: string; url: string }[] = [
  { motif: /carrefour/i, nom: "Carrefour", url: "https://www.carrefour.fr/courses" },
  { motif: /leclerc/i, nom: "E.Leclerc Drive", url: "https://www.leclercdrive.fr/" },
  { motif: /intermarch/i, nom: "Intermarché", url: "https://www.intermarche.com/" },
  { motif: /auchan/i, nom: "Auchan", url: "https://www.auchan.fr/" },
  { motif: /(super|hyper|u express|système|systeme)\s*u\b|^u$/i, nom: "Courses U", url: "https://www.coursesu.com/" },
  { motif: /monoprix/i, nom: "Monoprix", url: "https://courses.monoprix.fr/" },
  { motif: /franprix/i, nom: "Franprix", url: "https://www.franprix.fr/" },
];

const SANS_DRIVE = /lidl|aldi|netto|grand frais|biocoop|picard/i;

export type Drive = { nom: string; url: string } | { nom: null; url: null; sansDrive: boolean };

export function driveDuMagasin(magasin: { nom: string; enseigne: string | null }): Drive {
  const texte = `${magasin.enseigne ?? ""} ${magasin.nom}`;
  const trouve = DRIVES.find((d) => d.motif.test(texte));
  if (trouve) return { nom: trouve.nom, url: trouve.url };
  return { nom: null, url: null, sansDrive: SANS_DRIVE.test(texte) };
}
