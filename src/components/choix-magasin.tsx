"use client";

import { useRouter } from "next/navigation";
import { useEffect, useMemo, useState, useTransition } from "react";
import { choisirMagasin } from "@/app/magasin/actions";
import {
  chercherCommunes,
  chercherMagasins,
  codePostalDe,
  type Commune,
  type MagasinTrouve,
} from "@/lib/magasins";

type Point = { lat: number; lon: number; code_postal: string | null; libelle: string };

const formaterDistance = (km: number) =>
  km < 1 ? `${Math.round(km * 1000 / 10) * 10} m` : `${km.toLocaleString("fr-FR", { maximumFractionDigits: 1 })} km`;

export function ChoixMagasin({ magasinActuel }: { magasinActuel: string | null }) {
  const router = useRouter();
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

  // Suggestions de villes pendant la frappe.
  useEffect(() => {
    if (texte.trim().length < 2 || texte === texteChoisi) return;
    const minuteur = setTimeout(() => {
      chercherCommunes(texte.trim())
        .then(setCommunes)
        .catch(() => setCommunes([]));
    }, 300);
    return () => clearTimeout(minuteur);
  }, [texte, texteChoisi]);

  const chercherAutour = async (p: Point) => {
    setPoint(p);
    setCommunes([]);
    setEnseigne(null);
    setErreur(null);
    setChargement("Recherche des magasins autour…");
    try {
      let liste = await chercherMagasins(p.lat, p.lon, 5);
      if (liste.length < 3) liste = await chercherMagasins(p.lat, p.lon, 15);
      setMagasins(liste.slice(0, 40));
    } catch {
      setErreur("La recherche de magasins n'a pas marché. Réessaie dans un instant.");
    } finally {
      setChargement(null);
    }
  };

  const utiliserPosition = () => {
    if (!("geolocation" in navigator)) {
      setErreur("Ton appareil ne permet pas la localisation. Tape plutôt ta ville.");
      return;
    }
    setErreur(null);
    setChargement("Localisation en cours…");
    navigator.geolocation.getCurrentPosition(
      async ({ coords }) => {
        const code = await codePostalDe(coords.latitude, coords.longitude);
        chercherAutour({ lat: coords.latitude, lon: coords.longitude, code_postal: code, libelle: "ta position" });
      },
      () => {
        setChargement(null);
        setErreur("Pas d'accès à ta position. Tu peux taper ta ville ou ton code postal à la place.");
      },
      { enableHighAccuracy: false, timeout: 10000, maximumAge: 600000 },
    );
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
        setErreur(resultat.erreur);
        setChoisi(null);
      } else {
        router.push("/courses");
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
          Utiliser ma position
        </button>
        <p className="text-center text-xs text-gris">
          Ta position sert seulement à trouver les magasins proches. Elle n&apos;est pas enregistrée.
        </p>
        <div className="flex items-center gap-3 text-sm text-gris" aria-hidden="true">
          <span className="h-px flex-1 bg-trait" /> ou <span className="h-px flex-1 bg-trait" />
        </div>
        <div className="relative">
          <label htmlFor="ville" className="sr-only">
            Ville ou code postal
          </label>
          <input
            id="ville"
            type="search"
            value={texte}
            onChange={(e) => {
              setTexte(e.target.value);
              if (e.target.value.trim().length < 2) setCommunes([]);
            }}
            placeholder="Ville ou code postal"
            autoComplete="postal-code"
            className="h-12 w-full rounded-full border border-trait bg-creme px-5 text-base placeholder:text-gris focus:border-sauge"
          />
          {communes.length > 0 && (
            <ul className="absolute inset-x-0 top-14 z-10 overflow-hidden rounded-2xl border border-trait bg-carte shadow-lg">
              {communes.map((c) => (
                <li key={`${c.libelle}-${c.lat}`}>
                  <button
                    type="button"
                    onClick={() => {
                      setTexte(c.libelle);
                      setTexteChoisi(c.libelle);
                      chercherAutour({ lat: c.lat, lon: c.lon, code_postal: c.code_postal, libelle: c.libelle });
                    }}
                    className="min-h-12 w-full px-5 text-left hover:bg-creme-fonce"
                  >
                    {c.libelle}
                  </button>
                </li>
              ))}
            </ul>
          )}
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
          <h2 className="font-titre text-xl font-semibold">
            {affiches.length > 0
              ? `${affiches.length} magasin${affiches.length > 1 ? "s" : ""} près de ${point?.libelle}`
              : `Aucun magasin trouvé près de ${point?.libelle}`}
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
                  {e ?? "Toutes les enseignes"}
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
                      {formaterDistance(m.distance_km)}
                      {m.adresse ? ` · ${m.adresse}` : ""}
                    </p>
                  </div>
                  <button
                    type="button"
                    disabled={choixEnCours || actuel}
                    onClick={() => choisir(m)}
                    className="min-h-11 shrink-0 rounded-full border border-sauge px-4 text-sm font-semibold text-sauge-fonce hover:bg-sauge-clair disabled:opacity-60"
                  >
                    {actuel ? "Ton magasin" : choisi === m.osm_id ? "…" : "Choisir"}
                  </button>
                </li>
              );
            })}
          </ul>
          <p className="text-xs text-gris">
            Données © les contributeurs d&apos;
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
