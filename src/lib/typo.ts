// Espace insécable avant « ? ! : ; » pour que le signe ne parte pas seul à la ligne.
export const insecable = (texte: string) => texte.replace(/ ([?!:;»])/g, "\u00a0$1").replace(/« /g, "«\u00a0");
