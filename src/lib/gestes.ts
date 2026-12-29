import { tt } from "@/i18n/langues";

// Bibliothèque des gestes de base : l'appli les repère dans le texte des étapes
// et propose « Voir le geste » juste en dessous (conseils + vidéo si on en a une).
// Pour ajouter une vidéo : mettre l'identifiant YouTube dans `youtube`
// et le nom de la chaîne dans `auteur` (ou un fichier de public/gestes/ dans `fichier`).
// Vérifié le 21/12/2026 : toutes ces vidéos acceptent l'intégration.

export type Geste = {
  id: string;
  titre: string;
  // Repère le geste dans le texte d'une étape (sans tenir compte des majuscules).
  motif: RegExp;
  conseils: string[];
  // Vidéo YouTube intégrée (lecteur officiel, l'auteur a autorisé l'intégration) :
  // jamais téléchargée ni copiée, le nom de la chaîne est affiché.
  youtube?: string;
  auteur?: string;
  fichier?: string;
};

export const GESTES: Geste[] = [
  {
    id: "emincer-oignon",
    youtube: "BiHRL06LXBk",
    auteur: "L'atelier des Chefs",
    titre: tt("Émincer ou ciseler un oignon"),
    motif: /(émince|émincé|cisel|hach|coupe)\w*[^.]{0,40}oignon|oignons?[^.]{0,25}(émincé|ciselé|haché|en dés|en lamelles)/i,
    conseils: [
      tt("Coupe l'oignon en deux de la tête à la racine, puis retire la peau. Garde la racine : elle tient les couches ensemble."),
      tt("Pose la moitié à plat. Pour des lamelles (émincer), tranche finement dans le sens de la longueur."),
      tt("Pour des petits dés (ciseler), fais d'abord des entailles dans la longueur sans aller jusqu'à la racine, puis tranche en travers."),
      tt("Replie les doigts de la main qui tient l'oignon (en « griffe ») : la lame glisse contre tes phalanges, pas sur le bout des doigts."),
    ],
  },
  {
    id: "hacher-ail",
    youtube: "jQogFrmCyxk",
    auteur: "L'atelier des Chefs",
    titre: tt("Éplucher et hacher l'ail"),
    motif: /(hach|écras|émince|presse)\w*[^.]{0,25}\bail\b|\bail\b[^.]{0,20}(haché|écrasé|émincé|pressé)|gousses? d'ail/i,
    conseils: [
      tt("Pose la gousse sur la planche et écrase-la d'un coup sec avec le plat du couteau : la peau se retire toute seule."),
      tt("Coupe le bout dur, puis tranche finement et repasse le couteau dessus en basculant la lame jusqu'à obtenir des tout petits morceaux."),
      tt("Pas le temps ? Un presse-ail ou une râpe fine font très bien l'affaire."),
    ],
  },
  {
    id: "cuire-riz",
    youtube: "aqxRvM14v1A",
    auteur: "Ricardo Cuisine",
    titre: tt("Cuire le riz"),
    motif: /(cui[st]|rinc|lave)\w*[^.]{0,60}\briz\b|\briz\b[^.]{0,60}(cuit|cuire|cuisson|rincé)/i,
    conseils: [
      tt("Rince le riz à l'eau froide jusqu'à ce qu'elle soit presque claire : il collera moins."),
      tt("Méthode simple (riz long) : 1 volume de riz pour 1,5 volume d'eau, une pincée de sel, couvercle, feu doux 12 minutes."),
      tt("Coupe le feu et laisse reposer 5 minutes à couvert avant d'aérer à la fourchette."),
    ],
  },
  {
    id: "cuire-pates",
    youtube: "aC4R8_yGvLk",
    auteur: "L'atelier des Chefs",
    titre: tt("Cuire les pâtes al dente"),
    motif: /al dente|(cui[st]|plonge)\w*[^.]{0,30}(pâtes|spaghetti|penne|fusilli|tagliatelle|orecchiette)/i,
    conseils: [
      tt("Beaucoup d'eau (1 litre pour 100 g), bien salée, et à gros bouillons avant de verser les pâtes."),
      tt("Remue la première minute pour qu'elles ne collent pas, puis compte le temps du paquet moins 1 minute."),
      tt("Goûte : al dente, le cœur résiste encore un peu sous la dent. Garde une louche d'eau de cuisson pour lier la sauce."),
    ],
  },
  {
    id: "mixer",
    titre: tt("Mixer sans risque"),
    motif: /\bmix(e|er|es|ez|é|ée|és|ées)\b|blender|mixeur/i,
    conseils: [
      tt("Ne remplis pas le bol à ras bord, surtout avec du chaud : la vapeur pousse le couvercle."),
      tt("Laisse tiédir une soupe quelques minutes, tiens le couvercle avec un torchon et démarre à vitesse lente."),
      tt("Avec un mixeur plongeant, garde la tête bien au fond avant d'allumer pour éviter les éclaboussures."),
    ],
  },
  {
    id: "raper",
    titre: tt("Râper sans se blesser"),
    motif: /\brâp/i,
    conseils: [
      tt("Pose la râpe bien stable sur une planche ou au-dessus d'une assiette."),
      tt("Râpe de haut en bas avec des gestes longs, sans forcer."),
      tt("Arrête-toi quand le morceau devient trop petit pour tes doigts : le reste ira dans une salade."),
    ],
  },
  {
    id: "couper-avocat",
    youtube: "eGw24ZarfFI",
    auteur: "L'atelier des Chefs",
    titre: tt("Ouvrir un avocat"),
    motif: /avocats?\b/i,
    conseils: [
      tt("Fais le tour de l'avocat avec le couteau jusqu'au noyau, puis tourne les deux moitiés en sens inverse."),
      tt("Retire le noyau avec une cuillère (plus sûr que de planter le couteau dedans)."),
      tt("Quadrille la chair dans la peau, puis récupère les dés avec une cuillère. Un filet de citron l'empêche de noircir."),
    ],
  },
  {
    id: "couper-mangue",
    youtube: "GvTxnPKHhJY",
    auteur: "L'atelier des Chefs",
    titre: tt("Couper une mangue"),
    motif: /mangues?\b/i,
    conseils: [
      tt("Le noyau est plat et large : pose la mangue sur la tranche et coupe de chaque côté du noyau, à environ 1 cm du centre."),
      tt("Quadrille la chair de chaque joue sans percer la peau, retourne-la comme un hérisson et détache les cubes."),
      tt("Récupère le reste de chair autour du noyau avec un petit couteau."),
    ],
  },
  {
    id: "carotte",
    youtube: "lU1-zVsfSms",
    auteur: "Chef Simon",
    titre: tt("Éplucher et tailler une carotte"),
    motif: /carottes?[^.]{0,30}(rondelles|bâtonnets|julienne|dés|râpée|épluch)|(épluch|coup|taill)\w*[^.]{0,25}carottes?/i,
    conseils: [
      tt("Épluche du haut vers le bas avec un économe, en tournant la carotte."),
      tt("Coupe-la d'abord en tronçons, puis fais une face plate pour qu'elle ne roule pas sur la planche."),
      tt("Rondelles : tranches régulières. Bâtonnets : tranches dans la longueur, puis en bandes. Julienne : pareil, mais très fin."),
    ],
  },
  {
    id: "separer-oeufs",
    youtube: "DaoeDfrEr2k",
    auteur: "Allrecipes France",
    titre: tt("Séparer le blanc du jaune"),
    motif: /sépar\w*[^.]{0,30}(blanc|jaune)|jaunes? d'œufs?|blancs? d'œufs?/i,
    conseils: [
      tt("Casse l'œuf sur une surface plate (plutôt que sur le bord du bol) : moins de morceaux de coquille."),
      tt("Fais passer le jaune d'une demi-coquille à l'autre au-dessus d'un bol : le blanc tombe dedans."),
      tt("Une seule trace de jaune empêche les blancs de monter : sépare chaque œuf au-dessus d'un petit bol à part."),
    ],
  },
  {
    id: "blancs-en-neige",
    youtube: "zFZ54VbFL8g",
    auteur: "L'atelier des Chefs",
    titre: tt("Monter des blancs en neige"),
    motif: /blancs? en neige|monte[rz]? les blancs/i,
    conseils: [
      tt("Bol et fouet bien propres et secs, blancs à température ambiante, une pincée de sel."),
      tt("Commence doucement, puis accélère quand ça mousse."),
      tt("C'est prêt quand les blancs ne glissent plus si tu penches le bol. Incorpore-les ensuite délicatement à la spatule, en soulevant."),
    ],
  },
  {
    id: "poeler-revenir",
    titre: tt("Faire revenir ou dorer"),
    motif: /fai[st]?\w* (revenir|dorer|suer)|fais? colorer|saisi[rs]?\b/i,
    conseils: [
      tt("Fais d'abord bien chauffer la poêle, puis l'huile, avant d'ajouter les aliments."),
      tt("Ne surcharge pas la poêle : trop d'aliments rendent de l'eau et bouillent au lieu de dorer. Fais en deux fois si besoin."),
      tt("Laisse colorer sans toucher pendant une à deux minutes avant de remuer."),
    ],
  },
  {
    id: "vanille",
    youtube: "7B5OpqC2sBk",
    auteur: "L'atelier des Chefs",
    titre: tt("Fendre une gousse de vanille"),
    motif: /gousses? de vanille/i,
    conseils: [
      tt("Pose la gousse à plat et fends-la en deux dans la longueur avec la pointe d'un couteau."),
      tt("Gratte l'intérieur avec le dos de la lame pour récupérer les graines."),
      tt("Fais infuser la gousse vide dans le lait ou la crème : elle a encore beaucoup de goût."),
    ],
  },
  {
    id: "petrir",
    youtube: "YV_vBmeKIKc",
    auteur: "CuisineAZ",
    titre: tt("Pétrir une pâte"),
    motif: /pétri/i,
    conseils: [
      tt("Écrase la pâte avec la paume vers l'avant, replie-la sur elle-même, tourne d'un quart de tour et recommence."),
      tt("Elle est prête quand elle devient lisse, souple et ne colle presque plus aux mains (5 à 10 minutes)."),
      tt("Si elle colle trop, ajoute un peu de farine, mais par petites pincées."),
    ],
  },
  {
    id: "bechamel",
    youtube: "IZ5b5kL6BPY",
    auteur: "L'atelier des Chefs",
    titre: tt("Réussir une béchamel"),
    // « roux » seulement comme préparation (« un roux ») : pas le sucre roux.
    motif: /béchamel|\b(un|le|ce|du|au) roux\b/i,
    conseils: [
      tt("Fais fondre le beurre, ajoute la même quantité de farine et remue 1 à 2 minutes sur feu moyen."),
      tt("Verse le lait froid petit à petit en fouettant sans arrêt : c'est ce qui évite les grumeaux."),
      tt("Laisse épaissir quelques minutes sans cesser de remuer, puis sale, poivre et ajoute une pointe de muscade."),
    ],
  },
  {
    id: "pocher-oeuf",
    youtube: "HcxJkjJswPM",
    auteur: "L'atelier des Chefs",
    titre: tt("Pocher un œuf"),
    // Il faut un œuf à côté : pas la « poche à douille ».
    motif: /poch[ée](?! à)[^.]{0,20}œufs?|œufs?[^.]{0,20}poché/i,
    conseils: [
      tt("Eau frémissante (pas à gros bouillons) avec un trait de vinaigre, sans sel."),
      tt("Casse l'œuf dans une tasse, crée un léger tourbillon et fais-le glisser au centre."),
      tt("Compte 3 minutes, puis sors-le avec une écumoire et pose-le sur du papier absorbant."),
    ],
  },
];

// Gestes repérés dans une étape (une seule fois chacun dans toute la recette,
// pour ne pas répéter le même bouton à chaque étape).
export function gestesParEtape(etapes: string[]): Geste[][] {
  const dejaVus = new Set<string>();
  return etapes.map((etape) => {
    const trouves = GESTES.filter((g) => !dejaVus.has(g.id) && g.motif.test(etape));
    trouves.forEach((g) => dejaVus.add(g.id));
    return trouves;
  });
}
