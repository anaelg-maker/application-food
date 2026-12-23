"use client";

import { useRouter } from "next/navigation";
import { useEffect, useMemo, useState, useTransition } from "react";
import { choisirBoucherie, choisirMagasin } from "@/app/magasin/actions";
import { useLangue, useT } from "@/i18n/client";
import {
  chercherBoucheries,
  chercherCommunes,
  chercherMagasins,
  completerAdresses,
  codePostalDe,
  type Commune,
  type MagasinTrouve,
} from "@/lib/magasins";

type Point = { lat: number; lon: number; code_postal: string | null; libelle: string };

const formaterDistance = (km: number, locale: string) =>
  km < 1 ? `${Math.round(km * 1000 / 10) * 10} m` : `${km.toLocaleString(locale, { maximumFractionDigits: 1 })} km`;

export function ChoixMagasin({
  magasinActuel,
  regimeViande = null,
  boucherieActuelle = null,
}: {
  magasinActuel: string | null;
  regimeViande?: "halal" | "casher" | null;
  boucherieActuelle?: string | null;
}) {
  const [boucheries, setBoucheries] = useState<MagasinTrouve[] | null>(null);
  const [boucherieChoisie, setBoucherieChoisie] = useState<string | null>(boucherieActuelle);
  const router = useRouter();
  const t = useT();
  const { locale } = useLangue();
  const [texte, setTexte] = useState("");
  const [communes, setCommunes] = useState<Commune[]>([]);
  const [texteChoisi, setTexteChoisi] = useState<string | null>(null);
  const [point, setPoint] = useState<Point | null>(null);
  const [magasins, setMagasins] = useState<MagasinTrouve[] | null>(null);
  const [enseigne, setEnseigne] = useState<string | null>(null);
  const [chargement, setChargement] = useState<string | null>(null);
  const [erreur, setErreur] = useState<string | null>(null);
  const [choixEnCours, demarrerChoix] = useTransition();
  const [choisi, setChoisi] = useState<string | null>(null);
  const [rayon, setRayon] = useState(3);

  // Suggestions de villes pendant la frappe.
  useEffect(() => {
    if (texte.trim().length < 2 || texte === texteChoisi) return;
    const minuteur = setTimeout(() => {
      chercherCommunes(texte.trim())
        .then((liste) => {
          setCommunes(liste);
          setErreur(liste.length === 0 ? t("Adresse introuvable. Vérifie l'orthographe ou tape ta ville ou ton code postal.") : null);
        })
        .catch(() => {
          setCommunes([]);
          setErreur(t("La recherche d'adresse n'a pas marché. Vérifie ta connexion et réessaie."));
        });
    }, 300);
    return () => clearTimeout(minuteur);
  }, [texte, texteChoisi, t]);

  const chercherAutour = async (p: Point, km = rayon) => {
    setPoint(p);
    setCommunes([]);
    setEnseigne(null);
    setErreur(null);
    setChargement(t("Recherche des magasins autour…"));
    try {
      // Boucheries en même temps, sans bloquer la liste des magasins.
      if (regimeViande) {
        setBoucheries(null);
        chercherBoucheries(p.lat, p.lon, Math.max(km, 5), regimeViande)
          .then(async (b) => {
            const liste = b.slice(0, 10);
            setBoucheries(liste);
            const adresses = await completerAdresses(liste);
            if (adresses.size) setBoucheries((actuel) => actuel && actuel.map((m) => ({ ...m, adresse: adresses.get(m.osm_id) ?? m.adresse })));
          })
          .catch(() => setBoucheries([]));
      }
      const liste = await chercherMagasins(p.lat, p.lon, km);
      const affiches = liste.slice(0, 60);
      setMagasins(affiches);
      // Les adresses manquantes arrivent juste après, sans retarder la liste.
      completerAdresses(affiches).then((adresses) => {
        if (adresses.size) setMagasins((actuel) => actuel && actuel.map((m) => ({ ...m, adresse: adresses.get(m.osm_id) ?? m.adresse })));
      });
    } catch {
      setErreur(t("La recherche de magasins n'a pas marché. Réessaie dans un instant."));
    } finally {
      setChargement(null);
    }
  };

  const utiliserPosition = () => {
    if (!("geolocation" in navigator)) {
      setErreur(t("Ton appareil ne permet pas la localisation. Tape plutôt ta ville."));
      return;
    }
    setErreur(null);
    setChargement(t("Localisation en cours…"));
    navigator.geolocation.getCurrentPosition(
      ({ coords }) => {
        const p = { lat: coords.latitude, lon: coords.longitude, code_postal: null, libelle: t("ta position") };
        chercherAutour(p);
        // Le code postal arrive en parallèle : il ne retarde pas la recherche.
        codePostalDe(p.lat, p.lon).then((code) => code && setPoint((actuel) => (actuel === null || actuel.lat !== p.lat ? actuel : { ...actuel, code_postal: code })));
      },
      (e) => {
        setChargement(null);
        setErreur(
          e.code === e.PERMISSION_DENIED
            ? t("Ton navigateur bloque l'accès à ta position. Autorise-le dans les réglages du navigateur (et, sur Mac, dans Réglages Système > Confidentialité > Service de localisation), ou tape ta ville ci-dessous.")
            : t("Ta position n'a pas pu être trouvée. Tape plutôt ta ville ou ton code postal ci-dessous."),
        );
      },
      { enableHighAccuracy: false, timeout: 10000, maximumAge: 600000 },
    );
  };

  const choisirCommune = (c: Commune) => {
    setTexte(c.libelle);
    setTexteChoisi(c.libelle);
    chercherAutour({ lat: c.lat, lon: c.lon, code_postal: c.code_postal, libelle: c.libelle });
  };

  // Touche Entrée : on prend la première ville proposée (ou on la cherche tout de suite).
  const validerVille = async () => {
    const tape = texte.trim();
    if (tape.length < 2) return;
    if (communes[0]) return choisirCommune(communes[0]);
    setChargement(t("Recherche de l'adresse…"));
    try {
      const liste = await chercherCommunes(tape);
      if (liste[0]) choisirCommune(liste[0]);
      else {
        setChargement(null);
        setErreur(t("Adresse introuvable. Vérifie l'orthographe ou tape ta ville ou ton code postal."));
      }
    } catch {
      setChargement(null);
      setErreur(t("La recherche d'adresse n'a pas marché. Vérifie ta connexion et réessaie."));
    }
  };

  const enseignes = useMemo(() => {
    const comptes = new Map<string, number>();
    for (const m of magasins ?? []) if (m.enseigne) comptes.set(m.enseigne, (comptes.get(m.enseigne) ?? 0) + 1);
    return [...comptes].sort((a, b) => b[1] - a[1]).map(([e]) => e).slice(0, 8);
  }, [magasins]);

  const affiches = (magasins ?? []).filter((m) => !enseigne || m.enseigne === enseigne);

  const choisir = (m: MagasinTrouve) =>
    demarrerChoix(async () => {
      setChoisi(m.osm_id);
      const resultat = await choisirMagasin({ ...m, code_postal: point?.code_postal ?? null });
      if (resultat.erreur) {
        setErreur(t(resultat.erreur));
        setChoisi(null);
      } else {
        // Avec une boucherie à choisir, on reste sur la page.
        if (!regimeViande) router.push("/courses");
        else router.refresh();
        setChoisi(null);
      }
    });

  const choisirLaBoucherie = (b: MagasinTrouve | null) =>
    demarrerChoix(async () => {
      const resultat = await choisirBoucherie(b && { osm_id: b.osm_id, nom: b.nom, adresse: b.adresse });
      if (resultat.erreur) setErreur(t(resultat.erreur));
      else {
        setBoucherieChoisie(b?.osm_id ?? null);
        router.refresh();
      }
    });

  return (
    <div className="flex flex-col gap-5">
      <div className="flex flex-col gap-3 rounded-carte border border-trait bg-carte p-4">
        <button
          type="button"
          onClick={utiliserPosition}
          className="min-h-12 rounded-full bg-sauge px-6 font-semibold text-white hover:bg-sauge-fonce"
        >
          {t("Utiliser ma position")}
        </button>
        <p className="text-center text-xs text-gris">
          {t("Ta position sert seulement à trouver les magasins proches. Elle n'est pas enregistrée.")}
        </p>
        <div className="flex items-center gap-3 text-sm text-gris" aria-hidden="true">
          <span className="h-px flex-1 bg-trait" /> {t("ou")} <span className="h-px flex-1 bg-trait" />
        </div>
        <form
          className="relative"
          onSubmit={(e) => {
            e.preventDefault();
            validerVille();
          }}
        >
          <label htmlFor="ville" className="sr-only">
            {t("Adresse, ville ou code postal")}
          </label>
          <input
            id="ville"
            type="search"
            value={texte}
            onChange={(e) => {
              setTexte(e.target.value);
              setErreur(null);
              if (e.target.value.trim().length < 2) setCommunes([]);
            }}
            placeholder={t("Ton adresse, ta ville ou ton code postal")}
            enterKeyHint="search"
            autoComplete="street-address"
            className="h-12 w-full rounded-full border border-trait bg-creme px-5 text-base placeholder:text-gris focus:border-sauge"
          />
          {communes.length > 0 && (
            <ul className="absolute inset-x-0 top-14 z-10 overflow-hidden rounded-2xl border border-trait bg-carte shadow-lg">
              {communes.map((c) => (
                <li key={`${c.libelle}-${c.lat}`}>
                  <button
                    type="button"
                    onClick={() => choisirCommune(c)}
                    className="min-h-12 w-full px-5 text-left hover:bg-creme-fonce"
                  >
                    {c.libelle}
                  </button>
                </li>
              ))}
            </ul>
          )}
        </form>
        <div className="flex flex-col gap-1 pt-1">
          <label htmlFor="rayon" className="flex justify-between text-sm font-medium">
            <span>{t("Distance maximale")}</span>
            <span className="text-sauge-fonce">{rayon} km</span>
          </label>
          <input
            id="rayon"
            type="range"
            min={1}
            max={10}
            step={1}
            value={rayon}
            onChange={(e) => setRayon(Number(e.target.value))}
            onPointerUp={() => point && chercherAutour(point)}
            onKeyUp={() => point && chercherAutour(point)}
            className="h-11 w-full accent-[var(--color-sauge)]"
          />
        </div>
      </div>

      {chargement && (
        <p role="status" className="text-center text-sm text-gris">
          {chargement}
        </p>
      )}
      {erreur && (
        <p role="alert" className="rounded-xl bg-terracotta-clair px-4 py-3 text-sm text-terracotta">
          {erreur}
        </p>
      )}

      {magasins && !chargement && (
        <section className="flex flex-col gap-3">
          <h2 className="font-titre text-xl font-extrabold">
            {affiches.length > 0
              ? affiches.length > 1
                ? t("{n} magasins près de {lieu}", { n: affiches.length, lieu: point?.libelle ?? "" })
                : t("{n} magasin près de {lieu}", { n: affiches.length, lieu: point?.libelle ?? "" })
              : t("Aucun magasin trouvé près de {lieu}", { lieu: point?.libelle ?? "" })}
          </h2>
          {enseignes.length > 1 && (
            <div className="-mx-4 flex gap-2 overflow-x-auto px-4 pb-1">
              {[null, ...enseignes].map((e) => (
                <button
                  key={e ?? "toutes"}
                  type="button"
                  aria-pressed={enseigne === e}
                  onClick={() => setEnseigne(e)}
                  className={`min-h-11 shrink-0 rounded-full border px-4 text-sm font-medium ${
                    enseigne === e ? "border-sauge bg-sauge text-white" : "border-trait bg-carte hover:border-sauge"
                  }`}
                >
                  {e ?? t("Toutes les enseignes")}
                </button>
              ))}
            </div>
          )}
          <ul className="flex flex-col gap-2">
            {affiches.map((m) => {
              const actuel = magasinActuel === m.osm_id;
              return (
                <li
                  key={m.osm_id}
                  className="flex items-center justify-between gap-3 rounded-carte border border-trait bg-carte p-4"
                >
                  <div className="min-w-0">
                    <p className="font-semibold">{m.nom}</p>
                    {m.enseigne && m.enseigne !== m.nom && <p className="text-sm text-sauge-fonce">{m.enseigne}</p>}
                    <p className="text-sm text-gris">
                      {formaterDistance(m.distance_km, locale)}
                      {m.adresse ? ` · ${m.adresse}` : ""}
                    </p>
                  </div>
                  <button
                    type="button"
                    disabled={choixEnCours || actuel}
                    onClick={() => choisir(m)}
                    className="min-h-11 shrink-0 rounded-full border border-sauge px-4 text-sm font-semibold text-sauge-fonce hover:bg-sauge-clair disabled:opacity-60"
                  >
                    {actuel ? t("Ton magasin") : choisi === m.osm_id ? "…" : t("Choisir")}
                  </button>
                </li>
              );
            })}
          </ul>
          {regimeViande && (
            <div className="mt-3 flex flex-col gap-2">
              <h2 className="font-titre text-xl font-extrabold">
                {t("Ta boucherie {regime}", { regime: t(regimeViande === "halal" ? "Halal" : "Casher").toLowerCase() })}{" "}
                <span className="font-sans text-sm font-normal text-gris">({t("facultatif")})</span>
              </h2>
              <p className="text-sm text-gris">
                {t("La viande sera prévue là-bas, et le reste des courses dans ton magasin.")}
              </p>
              {boucheries === null ? (
                <p role="status" className="text-sm text-gris">{t("Recherche des boucheries…")}</p>
              ) : boucheries.length === 0 ? (
                <p className="text-sm text-gris">{t("Aucune boucherie connue dans ce coin.")}</p>
              ) : (
                <ul className="flex flex-col gap-2">
                  {boucheries.map((b) => {
                    const actuelle = boucherieChoisie === b.osm_id;
                    return (
                      <li key={b.osm_id} className="flex items-center justify-between gap-3 rounded-carte border border-trait bg-carte p-4">
                        <div className="min-w-0">
                          <p className="font-semibold">{b.nom}</p>
                          <p className="text-sm text-gris">
                            {formaterDistance(b.distance_km, locale)}
                            {b.adresse ? ` · ${b.adresse}` : ""}
                          </p>
                        </div>
                        <button
                          type="button"
                          disabled={choixEnCours}
                          onClick={() => choisirLaBoucherie(actuelle ? null : b)}
                          className="min-h-11 shrink-0 rounded-full border border-sauge px-4 text-sm font-semibold text-sauge-fonce hover:bg-sauge-clair disabled:opacity-60"
                        >
                          {actuelle ? t("Retirer") : t("Choisir")}
                        </button>
                      </li>
                    );
                  })}
                </ul>
              )}
            </div>
          )}
          <p className="text-xs text-gris">
            {t("Données © les contributeurs d'")}
            <a href="https://www.openstreetmap.org/copyright" target="_blank" rel="noopener noreferrer" className="underline">
              OpenStreetMap
            </a>
            .
          </p>
        </section>
      )}
    </div>
  );
}
