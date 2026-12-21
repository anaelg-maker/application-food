# Marque de l'appli (nom, logo, couleurs)

Tout ce qui change quand le nom ou le logo définitif arrive est ici, ou à un seul autre endroit.

| À changer | Où | Ensuite |
|---|---|---|
| Nom de l'appli (site) | `src/lib/appli.ts` (`NOM_APPLI`) | rien |
| Nom de l'appli (stores) | `mobile/capacitor.config.ts` (`appName`) | `cd mobile && npx cap sync` |
| Logo | remplacer `marque/logo.svg`, `src/app/icon.svg` et `src/components/logo.tsx` (même dessin) | `npm run icones` puis `cd mobile && npx capacitor-assets generate` |
| Couleurs | `src/app/globals.css` (`@theme`) et `src/lib/appli.ts` (`COULEUR_*`) | `npm run icones` |

`npm run icones` fabrique toutes les icônes du site (onglet, écran d'accueil du téléphone)
et les images sources des applis Android / iOS (`mobile/assets/`).
