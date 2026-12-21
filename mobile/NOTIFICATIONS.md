# Notifications (rappels de la semaine)

Tout est gratuit : Firebase (Google) pour Android, le service d'Apple pour l'iPhone.

## Ce qui marche déjà dans le code

- Dans l'appli (pas dans le navigateur), la page **Profil** propose « Recevoir les rappels ».
- Le téléphone est enregistré dans Supabase (table `appareils_notifications`, chacun ne voit que les siens).
- Chaque dimanche vers 10 h (heure de Paris), Vercel lance `/api/rappels`, qui envoie
  « C'est le moment de choisir tes recettes ». Un appui ouvre l'onglet Semaine.
- Tant que les clés ci-dessous manquent, rien n'est envoyé et rien ne casse.

## Android : créer Firebase (gratuit, 5 minutes)

1. Aller sur https://console.firebase.google.com avec ton compte Google, « Créer un projet »
   (nom : Yummizy ; Google Analytics : non).
2. Dans le projet : icône Android, nom du package `com.yummizy.app`, « Enregistrer l'application ».
3. Télécharger `google-services.json` et l'envoyer à Claude (il le met dans `mobile/android/app/`).
4. Roue dentée > Paramètres du projet > Comptes de service > « Générer une nouvelle clé privée ».
   Ce fichier est **secret** : ne pas l'envoyer dans la discussion. Ouvrir le fichier, tout copier,
   et le coller dans Vercel > projet application-food-gwrs > Settings > Environment Variables,
   nom `FIREBASE_COMPTE_SERVICE`.

## Vercel : deux autres clés

- `SUPABASE_SECRET_KEY` : Supabase > Project Settings > API Keys > « Secret keys » (commence par `sb_secret_`).
- `CRON_SECRET` : n'importe quelle longue suite de lettres et chiffres (au moins 16), inventée.

## iPhone : plus tard, avec le compte Apple Developer

Apple Developer > Certificates, IDs & Profiles > Keys > « + », cocher Apple Push Notifications service,
télécharger le fichier `.p8`, puis dans Vercel :
`APNS_CLE` (contenu du fichier), `APNS_CLE_ID` (Key ID), `APNS_EQUIPE_ID` (Team ID).
Mettre `aps-environment` à `production` dans `ios/App/App/App.entitlements` avant l'envoi à l'App Store.
