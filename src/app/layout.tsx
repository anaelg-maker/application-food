import type { Metadata, Viewport } from "next";
import { Inter, Plus_Jakarta_Sans } from "next/font/google";
import Link from "next/link";
import { IconeProfil } from "@/components/icones";
import { Logo } from "@/components/logo";
import { NavigationBas, NavigationHaut } from "@/components/navigation";
import { NOM_APPLI } from "@/lib/appli";
import "./globals.css";

const inter = Inter({ variable: "--font-inter", subsets: ["latin"] });
const jakarta = Plus_Jakarta_Sans({ variable: "--font-jakarta", subsets: ["latin"], weight: ["700", "800"] });

export const metadata: Metadata = {
  title: { default: NOM_APPLI, template: `%s · ${NOM_APPLI}` },
  description: "Des recettes faciles et pas chères, et les courses qui vont avec.",
  appleWebApp: { capable: true, title: NOM_APPLI, statusBarStyle: "default" },
};

export const viewport: Viewport = {
  themeColor: "#fff5e6",
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="fr" className={`${inter.variable} ${jakarta.variable} antialiased`}>
      <body className="min-h-dvh">
        <div className="taches" aria-hidden="true">
          <span className="bg-soleil" style={{ width: 420, height: 380, top: -120, right: -140 }} />
          <span className="bg-pousse" style={{ width: 360, height: 340, bottom: -120, left: -120 }} />
          <span className="bg-orange" style={{ width: 220, height: 200, top: "40%", right: -90 }} />
          <span className="bg-citron" style={{ width: 180, height: 170, top: "18%", left: -70 }} />
        </div>
        <header className="sticky top-0 z-20 border-b border-trait bg-creme/95 backdrop-blur">
          <div className="mx-auto flex max-w-5xl items-center justify-between gap-4 px-4 py-2">
            <Link href="/" aria-label={`${NOM_APPLI}, accueil`} className="shrink-0">
              <Logo />
            </Link>
            <NavigationHaut />
            <Link
              href="/profil"
              aria-label="Mon profil"
              className="inline-flex size-11 items-center justify-center rounded-full text-encre hover:bg-creme-fonce"
            >
              <IconeProfil />
            </Link>
          </div>
        </header>
        <main className="mx-auto max-w-5xl px-4 pt-6 pb-28 md:pb-12">{children}</main>
        <NavigationBas />
      </body>
    </html>
  );
}
