# Applis Android et iOS

Les applis sont une **enveloppe [Capacitor](https://capacitorjs.com)** autour du site en ligne
(`https://application-food-gwrs.vercel.app`). Elles ouvrent le site en plein écran, avec l'icône,
l'écran de démarrage et la barre d'état d'une vraie appli.

**Avantage principal** : une seule base de code. Chaque mise en ligne du site met aussi à jour
les applis, sans repasser par la validation d'Apple et de Google. On ne republie dans les stores
que si on change l'icône, le nom ou qu'on ajoute une fonction du téléphone (notifications…).

## Changer le nom ou le logo

Voir `marque/README.md`. En résumé :

1. Nom : `src/lib/appli.ts` (site) et `appName` dans `mobile/capacitor.config.ts` (applis).
2. Logo : remplacer `marque/logo.svg`, puis `npm run icones` (à la racine) et
   `cd mobile && npm run icones && npx cap sync`.
3. `appId` (`com.yummizy.app`) : identifiant permanent dans les stores, à confirmer avant la
   première publication (il ne pourra plus changer ensuite).

## Fabriquer les applis

Il faut Node 24 ou plus.

```bash
cd mobile
npm ci
npx cap sync
npx cap open android   # Android Studio (Windows, Mac ou Linux)
npx cap open ios       # Xcode (Mac uniquement)
```

Sans ordinateur : GitHub fabrique automatiquement un `.apk` Android de test et vérifie que
l'appli iOS compile (onglet *Actions* du dépôt, workflow « Applis mobiles »).

## À faire avant la publication

- Comptes : Apple Developer (99 $/an) et Google Play Console (25 $ une fois).
- Google Play (compte personnel) : test fermé avec au moins 12 testeurs pendant 14 jours.
- Apple : ajouter au moins une vraie fonction du téléphone (ex. notifications) pour ne pas être
  refusé comme « simple site dans une appli » (règle 4.2), et un moyen de supprimer son compte
  dans l'appli (déjà fait : page Compte).
- Liens d'activation par e-mail : ils s'ouvrent dans le navigateur, pas dans l'appli. À régler
  avec les « liens universels » une fois le nom de domaine acheté.
