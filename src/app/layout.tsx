import type { Metadata, Viewport } from "next";
import { Fraunces, Inter } from "next/font/google";
import Link from "next/link";
import { IconeProfil } from "@/components/icones";
import { NavigationBas, NavigationHaut } from "@/components/navigation";
import { NOM_APPLI } from "@/lib/appli";
import "./globals.css";

const inter = Inter({ variable: "--font-inter", subsets: ["latin"] });
const fraunces = Fraunces({ variable: "--font-fraunces", subsets: ["latin"] });

export const metadata: Metadata = {
  title: { default: NOM_APPLI, template: `%s · ${NOM_APPLI}` },
  description: "Des recettes faciles et pas chères, et les courses qui vont avec.",
};

export const viewport: Viewport = {
  themeColor: "#f6efe2",
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="fr" className={`${inter.variable} ${fraunces.variable} antialiased`}>
      <body className="min-h-dvh">
        <header className="sticky top-0 z-20 border-b border-trait bg-creme/95 backdrop-blur">
          <div className="mx-auto flex max-w-5xl items-center justify-between gap-4 px-4 py-2">
            <Link href="/" className="font-titre text-xl font-semibold text-sauge-fonce">
              {NOM_APPLI}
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
