import type { CapacitorConfig } from "@capacitor/cli";

// Les applis Android et iOS affichent le site en ligne dans une fenêtre plein écran :
// chaque mise en ligne du site met aussi les applis à jour, sans repasser par les stores.
// Voir mobile/README.md pour changer le nom, le logo ou l'adresse du site.
const ADRESSE_SITE = "https://www.yummizy.com";

const config: CapacitorConfig = {
  // Identifiant unique de l'appli dans les stores. ⚠️ Il ne pourra PLUS changer après la
  // première publication : à confirmer quand le nom définitif sera choisi.
  appId: "com.yummizy.app",
  // Nom affiché sous l'icône du téléphone (garder le même que NOM_APPLI dans src/lib/appli.ts).
  appName: "Yummizy",
  webDir: "www",
  server: {
    url: ADRESSE_SITE,
    // Page affichée si le site ne répond pas (www/index.html).
    errorPath: "index.html",
  },
  backgroundColor: "#fff5e6",
  // Permet au site de savoir qu'il tourne dans l'appli (ex. : cacher « Continuer avec Google »,
  // que Google refuse dans les fenêtres d'appli).
  appendUserAgent: "YummizyApp",
  android: { allowMixedContent: false },
  ios: { contentInset: "never", scrollEnabled: true },
  plugins: {
    SplashScreen: {
      launchShowDuration: 1200,
      launchAutoHide: true,
      backgroundColor: "#fff5e6",
      showSpinner: false,
    },
    // Barre d'état (heure, batterie) en texte foncé sur le fond crème, site bord à bord.
    // Rappels (ex. « Choisis tes recettes de la semaine ») : affichés aussi si l'appli est ouverte.
    PushNotifications: { presentationOptions: ["badge", "sound", "alert"] },
    SystemBars: { insetsHandling: "native", style: "LIGHT" },
  },
};

export default config;
