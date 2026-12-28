import type { Metadata, Viewport } from "next";
import { Inter, Plus_Jakarta_Sans } from "next/font/google";
import Link from "next/link";
import { AccueilPremierLancement } from "@/components/accueil-premier-lancement";
import { IconeProfil } from "@/components/icones";
import { Logo } from "@/components/logo";
import { NavigationBas, NavigationHaut } from "@/components/navigation";
import { OuvertureNotification } from "@/components/rappels-notifications";
import { ServiceWorker } from "@/components/service-worker";
import { COULEUR_FOND, DESCRIPTION_APPLI, NOM_APPLI } from "@/lib/appli";
import { FournisseurLangue } from "@/i18n/client";
import { langueActuelle, messagesDe, traducteur } from "@/i18n/serveur";
import "./globals.css";

const inter = Inter({ variable: "--font-inter", subsets: ["latin"] });
const jakarta = Plus_Jakarta_Sans({ variable: "--font-jakarta", subsets: ["latin"], weight: ["700", "800"] });

export async function generateMetadata(): Promise<Metadata> {
  const t = await traducteur();
  return {
  title: { default: NOM_APPLI, template: `%s · ${NOM_APPLI}` },
  description: t(DESCRIPTION_APPLI),
  applicationName: NOM_APPLI,
  // Installé sur l'écran d'accueil d'un iPhone : plein écran, nom et icône de l'appli.
  // Icônes : src/app/icon.svg, favicon.ico et apple-icon.png (voir marque/README.md).
  appleWebApp: { capable: true, title: NOM_APPLI, statusBarStyle: "default" },
  };
}

export const viewport: Viewport = {
  themeColor: COULEUR_FOND,
  // Le site va jusqu'aux bords de l'écran (encoche, barre du bas) dans l'appli installée ;
  // l'en-tête et la barre d'onglets laissent la place nécessaire (safe-area).
  viewportFit: "cover",
};

export default async function RootLayout({ children }: LayoutProps<"/">) {
  const [langue, t] = await Promise.all([langueActuelle(), traducteur()]);
  return (
    <html lang={langue} className={`${inter.variable} ${jakarta.variable} antialiased`}>
      <body className="min-h-dvh">
        <FournisseurLangue langue={langue} messages={messagesDe(langue)}>
        <div className="taches" aria-hidden="true">
          <span className="bg-soleil" style={{ width: 420, height: 380, top: -120, right: -140 }} />
          <span className="bg-pousse" style={{ width: 360, height: 340, bottom: -120, left: -120 }} />
          <span className="bg-orange" style={{ width: 220, height: 200, top: "40%", right: -90 }} />
          <span className="bg-citron" style={{ width: 180, height: 170, top: "18%", left: -70 }} />
        </div>
        <header className="sticky top-0 z-20 border-b border-trait bg-creme/95 pt-[env(safe-area-inset-top)] backdrop-blur">
          <div className="mx-auto flex max-w-5xl items-center justify-between gap-4 px-4 py-2">
            <Link href="/" aria-label={t("{appli}, accueil", { appli: NOM_APPLI })} className="shrink-0">
              <Logo />
            </Link>
            <NavigationHaut />
            <Link
              href="/profil"
              aria-label={t("Mon profil")}
              className="inline-flex size-11 items-center justify-center rounded-full text-encre hover:bg-creme-fonce"
            >
              <IconeProfil />
            </Link>
          </div>
        </header>
        <main className="mx-auto max-w-5xl px-4 pt-6 pb-8">{children}</main>
        <footer className="mx-auto flex max-w-5xl flex-wrap justify-center gap-x-4 gap-y-1 px-4 pb-28 text-xs text-gris md:pb-8">
          <Link href="/mentions-legales" className="underline-offset-4 hover:underline">
            {t("Mentions légales")}
          </Link>
          <Link href="/confidentialite" className="underline-offset-4 hover:underline">
            {t("Confidentialité")}
          </Link>
          <a href="mailto:contact@yummizy.com" className="underline-offset-4 hover:underline">
            contact@yummizy.com
          </a>
        </footer>
        <NavigationBas />
        <ServiceWorker />
        <OuvertureNotification />
        <AccueilPremierLancement />
        </FournisseurLangue>
      </body>
    </html>
  );
}
