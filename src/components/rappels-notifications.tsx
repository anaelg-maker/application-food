"use client";

import { useT } from "@/i18n/client";
import { useRouter } from "next/navigation";
import { useEffect, useState } from "react";
import { enregistrerAppareil, retirerAppareil } from "@/app/notifications/actions";

// Fonctions du téléphone fournies par l'appli Android / iOS (Capacitor).
// Absentes dans un navigateur : la carte ne s'affiche alors pas.
type Ecouteur = { remove: () => Promise<void> };
type PluginNotifications = {
  requestPermissions: () => Promise<{ receive: "granted" | "denied" | "prompt" | "prompt-with-rationale" }>;
  register: () => Promise<void>;
  unregister: () => Promise<void>;
  addListener(evenement: "registration", rappel: (jeton: { value: string }) => void): Promise<Ecouteur>;
  addListener(evenement: "registrationError", rappel: (erreur: { error: string }) => void): Promise<Ecouteur>;
  addListener(
    evenement: "pushNotificationActionPerformed",
    rappel: (action: { notification: { data?: { lien?: unknown } } }) => void,
  ): Promise<Ecouteur>;
};
type CapacitorGlobal = {
  isNativePlatform?: () => boolean;
  getPlatform?: () => string;
  Plugins?: { PushNotifications?: PluginNotifications };
};

const CLE_JETON = "jeton-notifications";

function pluginNatif() {
  const capacitor = (window as unknown as { Capacitor?: CapacitorGlobal }).Capacitor;
  const plugin = capacitor?.Plugins?.PushNotifications;
  const plateforme = capacitor?.getPlatform?.();
  if (!capacitor?.isNativePlatform?.() || !plugin || (plateforme !== "android" && plateforme !== "ios")) return null;
  return { plugin, plateforme };
}

// Un appui sur une notification ouvre la bonne page (ex. /semaine). Monté une fois dans le layout.
export function OuvertureNotification() {
  const router = useRouter();
  useEffect(() => {
    const natif = pluginNatif();
    if (!natif) return;
    const ecouteur = natif.plugin.addListener("pushNotificationActionPerformed", ({ notification }) => {
      const lien = notification.data?.lien;
      if (typeof lien === "string" && lien.startsWith("/")) router.push(lien);
    });
    return () => void ecouteur.then((e) => e.remove());
  }, [router]);
  return null;
}

// Demande au téléphone son jeton de notifications (donné par Google ou Apple).
async function demanderJeton(plugin: PluginNotifications) {
  let resoudre: (jeton: string) => void = () => {};
  let rejeter: (erreur: Error) => void = () => {};
  const jeton = new Promise<string>((ok, ko) => {
    resoudre = ok;
    rejeter = ko;
  });
  const ecouteurs = await Promise.all([
    plugin.addListener("registration", ({ value }) => resoudre(value)),
    plugin.addListener("registrationError", ({ error }) => rejeter(new Error(error))),
  ]);
  const delai = setTimeout(() => rejeter(new Error("délai dépassé")), 15000);
  try {
    await plugin.register();
    return await jeton;
  } finally {
    clearTimeout(delai);
    await Promise.all(ecouteurs.map((e) => e.remove()));
  }
}

type Etat = "inconnu" | "absent" | "actif" | "inactif" | "en-cours" | "refuse" | "erreur";

export function RappelsNotifications() {
  const [etat, setEtat] = useState<Etat>("inconnu");
  const t = useT();

  useEffect(() => {
    const natif = pluginNatif();
    // eslint-disable-next-line react-hooks/set-state-in-effect -- lecture unique de l'état du téléphone
    setEtat(!natif ? "absent" : localStorage.getItem(CLE_JETON) ? "actif" : "inactif");
  }, []);

  if (etat === "inconnu" || etat === "absent") return null;

  async function activer() {
    const natif = pluginNatif();
    if (!natif) return;
    setEtat("en-cours");
    try {
      const { receive } = await natif.plugin.requestPermissions();
      if (receive !== "granted") return setEtat("refuse");

      const jeton = await demanderJeton(natif.plugin);
      const { ok } = await enregistrerAppareil(jeton, natif.plateforme);
      if (!ok) return setEtat("erreur");
      localStorage.setItem(CLE_JETON, jeton);
      setEtat("actif");
    } catch {
      setEtat("erreur");
    }
  }

  async function desactiver() {
    const natif = pluginNatif();
    const jeton = localStorage.getItem(CLE_JETON);
    setEtat("en-cours");
    if (jeton) await retirerAppareil(jeton);
    await natif?.plugin.unregister().catch(() => {});
    localStorage.removeItem(CLE_JETON);
    setEtat("inactif");
  }

  return (
    <section className="flex flex-col gap-3 rounded-carte border border-trait bg-carte p-4">
      <h2 className="font-titre text-lg font-extrabold">{t("Rappels sur ton téléphone")}</h2>
      <p className="text-sm text-gris">
        {t("Un petit message par semaine pour choisir tes recettes et préparer tes courses. Rien d'autre.")}
      </p>
      {etat === "refuse" && (
        <p className="text-sm text-tomate">
          {t("Les notifications sont bloquées. Tu peux les autoriser dans les réglages du téléphone.")}
        </p>
      )}
      {etat === "erreur" && (
        <p className="text-sm text-tomate">{t("Impossible d'activer les rappels pour l'instant. Réessaie plus tard.")}</p>
      )}
      {etat === "actif" ? (
        <button
          type="button"
          onClick={desactiver}
          className="inline-flex min-h-12 items-center justify-center rounded-full border border-trait px-6 font-semibold hover:bg-creme-fonce"
        >
          {t("Arrêter les rappels")}
        </button>
      ) : (
        <button
          type="button"
          onClick={activer}
          disabled={etat === "en-cours"}
          className="inline-flex min-h-12 items-center justify-center rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce disabled:opacity-60"
        >
          {etat === "en-cours" ? t("Un instant…") : t("Recevoir les rappels")}
        </button>
      )}
    </section>
  );
}
