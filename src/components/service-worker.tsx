"use client";

import { useEffect } from "react";

// Enregistre le service worker (page « hors ligne » et installation sur l'écran d'accueil).
export function ServiceWorker() {
  useEffect(() => {
    if (process.env.NODE_ENV === "production" && "serviceWorker" in navigator) {
      navigator.serviceWorker.register("/sw.js").catch(() => {});
    }
  }, []);
  return null;
}
