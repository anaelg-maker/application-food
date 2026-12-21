import "server-only";
import { createSign, sign as signer } from "node:crypto";
import { connect } from "node:http2";

// Envoi des notifications : Android par Firebase (Google), iPhone directement par Apple (APNs).
// Les deux services sont gratuits. Rien n'est envoyé tant que les clés manquent dans Vercel :
// - FIREBASE_COMPTE_SERVICE : fichier JSON du « compte de service » Firebase (copié tel quel) ;
// - APNS_CLE (contenu du fichier .p8), APNS_CLE_ID, APNS_EQUIPE_ID : clé Apple, avec le compte développeur ;
// - APNS_BUNDLE_ID (facultatif, sinon com.yummizy.app) et APNS_SANDBOX=1 pour les applis de test.

export type Notification = { titre: string; texte: string; lien?: string };
export type Resultat = "envoye" | "jeton-perime" | "erreur" | "non-configure";

const base64url = (texte: string | Buffer) => Buffer.from(texte).toString("base64url");

// --- Android (Firebase Cloud Messaging, API v1) ---

type CompteService = { project_id: string; client_email: string; private_key: string };
let jetonGoogle: { valeur: string; expire: number } | null = null;

function compteFirebase(): CompteService | null {
  try {
    const compte = JSON.parse(process.env.FIREBASE_COMPTE_SERVICE ?? "");
    return compte?.project_id && compte.client_email && compte.private_key ? compte : null;
  } catch {
    return null;
  }
}

async function accesGoogle(compte: CompteService) {
  const maintenant = Math.floor(Date.now() / 1000);
  if (jetonGoogle && jetonGoogle.expire > maintenant + 60) return jetonGoogle.valeur;

  const entete = base64url(JSON.stringify({ alg: "RS256", typ: "JWT" }));
  const contenu = base64url(
    JSON.stringify({
      iss: compte.client_email,
      scope: "https://www.googleapis.com/auth/firebase.messaging",
      aud: "https://oauth2.googleapis.com/token",
      iat: maintenant,
      exp: maintenant + 3600,
    }),
  );
  const signature = createSign("RSA-SHA256").update(`${entete}.${contenu}`).sign(compte.private_key, "base64url");
  const reponse = await fetch("https://oauth2.googleapis.com/token", {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams({
      grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer",
      assertion: `${entete}.${contenu}.${signature}`,
    }),
  });
  if (!reponse.ok) throw new Error(`Google OAuth ${reponse.status}`);
  const { access_token, expires_in } = (await reponse.json()) as { access_token: string; expires_in: number };
  jetonGoogle = { valeur: access_token, expire: maintenant + expires_in };
  return access_token;
}

async function envoyerAndroid(jeton: string, n: Notification): Promise<Resultat> {
  const compte = compteFirebase();
  if (!compte) return "non-configure";
  const reponse = await fetch(`https://fcm.googleapis.com/v1/projects/${compte.project_id}/messages:send`, {
    method: "POST",
    headers: { Authorization: `Bearer ${await accesGoogle(compte)}`, "Content-Type": "application/json" },
    body: JSON.stringify({
      message: {
        token: jeton,
        notification: { title: n.titre, body: n.texte },
        data: n.lien ? { lien: n.lien } : undefined,
        android: { priority: "normal" },
      },
    }),
  });
  if (reponse.ok) return "envoye";
  // Téléphone désinstallé ou jeton remplacé : on l'oublie.
  return reponse.status === 404 || (await reponse.text()).includes("UNREGISTERED") ? "jeton-perime" : "erreur";
}

// --- iPhone (Apple Push Notification service) ---

let jetonApple: { valeur: string; cree: number } | null = null;

function cleApple() {
  const cle = process.env.APNS_CLE?.replace(/\\n/g, "\n");
  const cleId = process.env.APNS_CLE_ID;
  const equipeId = process.env.APNS_EQUIPE_ID;
  return cle && cleId && equipeId ? { cle, cleId, equipeId } : null;
}

function accesApple(c: { cle: string; cleId: string; equipeId: string }) {
  const maintenant = Math.floor(Date.now() / 1000);
  // Apple demande de renouveler ce jeton entre 20 et 60 minutes.
  if (jetonApple && maintenant - jetonApple.cree < 40 * 60) return jetonApple.valeur;
  const entete = base64url(JSON.stringify({ alg: "ES256", kid: c.cleId }));
  const contenu = base64url(JSON.stringify({ iss: c.equipeId, iat: maintenant }));
  const signature = signer("sha256", Buffer.from(`${entete}.${contenu}`), { key: c.cle, dsaEncoding: "ieee-p1363" });
  jetonApple = { valeur: `${entete}.${contenu}.${base64url(signature)}`, cree: maintenant };
  return jetonApple.valeur;
}

function envoyerIos(jeton: string, n: Notification): Promise<Resultat> {
  const c = cleApple();
  if (!c) return Promise.resolve("non-configure");
  const hote = process.env.APNS_SANDBOX === "1" ? "api.sandbox.push.apple.com" : "api.push.apple.com";

  return new Promise((resoudre) => {
    const session = connect(`https://${hote}`);
    session.on("error", () => resoudre("erreur"));
    const requete = session.request({
      ":method": "POST",
      ":path": `/3/device/${jeton}`,
      authorization: `bearer ${accesApple(c)}`,
      "apns-topic": process.env.APNS_BUNDLE_ID || "com.yummizy.app",
      "apns-push-type": "alert",
      "content-type": "application/json",
    });
    requete.on("response", (entetes) => {
      const statut = Number(entetes[":status"]);
      requete.resume();
      requete.on("end", () => {
        session.close();
        resoudre(statut === 200 ? "envoye" : statut === 410 || statut === 400 ? "jeton-perime" : "erreur");
      });
    });
    requete.on("error", () => resoudre("erreur"));
    requete.end(JSON.stringify({ aps: { alert: { title: n.titre, body: n.texte }, sound: "default" }, lien: n.lien }));
  });
}

export function envoyerNotification(plateforme: string, jeton: string, n: Notification): Promise<Resultat> {
  return plateforme === "ios" ? envoyerIos(jeton, n) : envoyerAndroid(jeton, n);
}

export const notificationsConfigurees = () => Boolean(compteFirebase() || cleApple());
