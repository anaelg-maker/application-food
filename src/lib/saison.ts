import { tt } from "@/i18n/langues";

// Catégorie de saison mise en avant en haut des recettes.
// Pour la retirer : passer jusquau à une date passée (ou supprimer ce fichier et ses 3 usages).
export const SAISON = {
  cle: "noel",
  jusquau: "2027-01-06", // inclus (Épiphanie)
  titre: tt("🎄 Spécial Noël"),
  sousTitre: tt("Des recettes de fêtes faciles, pour régaler sans y passer la journée."),
  puce: tt("🎄 Noël"),
  slugs: [
    "poulet-roti-citron-ail-thym",
    "filet-mignon-porc-moutarde",
    "filet-mignon-croute-feuilletee",
    "parmentier-canard-patate-douce",
    "wellington-vegetal",
    "wellington-lentilles-chataignes",
    "gratin-dauphinois",
    "cabillaud-creme-citron",
    "saumon-papillote-poireaux-carottes",
    "saumon-gravlax-betterave",
    "veloute-chataignes",
    "verrines-saumon-fume-concombre",
    "sapin-feuillete-deux-pestos",
    "toasts-crevettes-caramelisees",
    "pernil-epaule-porc-rotie",
    "buche-tiramisu-sans-cuisson",
    "buche-creme-marrons-poire",
    "truffes-chocolat",
    "sables-de-noel",
    "rochers-coco",
    "cinnamon-rolls-orange",
    "panettone-perdu",
    "pain-epices-air-fryer",
    "chocolat-chaud-epice",
    "cinnamon-rolls-poele",
  ],
};

export const saisonActive = (maintenant = new Date()) =>
  maintenant.toLocaleDateString("fr-CA", { timeZone: "Europe/Paris" }) <= SAISON.jusquau;
