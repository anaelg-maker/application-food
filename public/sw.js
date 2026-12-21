// Service worker volontairement minimal : il ne garde en mémoire que la page « hors ligne ».
// Les recettes, le compte et les courses viennent toujours du serveur (jamais de vieille donnée).
const CACHE = "hors-ligne-v1";
const PAGE_HORS_LIGNE = "/hors-ligne.html";

self.addEventListener("install", (event) => {
  event.waitUntil(caches.open(CACHE).then((cache) => cache.addAll([PAGE_HORS_LIGNE, "/icones/icone-192.png"])));
  self.skipWaiting();
});

self.addEventListener("activate", (event) => {
  event.waitUntil(
    caches
      .keys()
      .then((cles) => Promise.all(cles.filter((cle) => cle !== CACHE).map((cle) => caches.delete(cle))))
      .then(() => self.clients.claim()),
  );
});

self.addEventListener("fetch", (event) => {
  if (event.request.mode === "navigate") {
    event.respondWith(fetch(event.request).catch(() => caches.match(PAGE_HORS_LIGNE)));
  } else if (new URL(event.request.url).pathname === "/icones/icone-192.png") {
    // Icône de la page hors ligne.
    event.respondWith(fetch(event.request).catch(() => caches.match(event.request)));
  }
});
