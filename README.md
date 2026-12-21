# Application food

Des recettes faciles et pas chères, filtrées selon ton temps, ton régime et ton budget, et bientôt les courses qui vont avec.

Cette première version contient :

- le **feed de recettes** avec recherche et filtres (temps, difficulté, prix, origine de la cuisine) ;
- la **fiche recette** (ingrédients, étapes, régimes compatibles) ;
- les **comptes** : inscription, connexion, profil (prénom, régime, budget de la semaine, nombre de personnes). Les régimes du profil filtrent automatiquement le feed ;
- l'onglet **Semaine** : un bouton « Ajouter à ma semaine » sur chaque recette, le choix des portions et une jauge qui compare le coût estimé à ton budget ;
- l'onglet **Courses** : la liste se fait toute seule à partir de la semaine, quantités adaptées aux portions, rangée par rayon, avec des cases à cocher et un bouton pour copier ou partager la liste ;
- l'onglet **Placard** : on note ce qu'on a déjà chez soi (avec des basiques en un geste), et ces articles sortent de la liste de courses ;
- **10 recettes d'exemple**, en attendant les vraies.

## Lancer l'appli sur ton ordinateur

Il faut [Node.js](https://nodejs.org) (version 20 ou plus).

```bash
npm install
npm run dev
```

Puis ouvre http://localhost:3000. Sans Supabase, l'appli marche en **mode démo** : les recettes d'exemple s'affichent, mais les comptes ne sont pas encore actifs.

## Brancher Supabase (base de données et comptes)

Supabase est gratuit pour démarrer (offre Free), ce qui tient dans le budget de test.

1. Crée un compte sur https://supabase.com puis un projet. **Choisis une région européenne** (Paris ou Francfort) : c'est important pour le RGPD.
2. Dans le projet, ouvre **SQL Editor**, colle le contenu de `supabase/migrations/0001_schema_initial.sql` et clique sur **Run**. Cela crée les tables.
3. Fais pareil avec `supabase/migrations/0002_semaine.sql` (Semaine), `supabase/migrations/0003_placard.sql` (Placard), `0004_magasin.sql` à `0007_macros.sql` (dans l'ordre), puis avec `supabase/seed.sql` pour ajouter les 10 recettes d'exemple.
4. Dans **Project Settings > API Keys**, copie l'URL du projet et la clé « publishable ».
5. Copie le fichier `.env.example` en `.env.local` et colle ces deux valeurs dedans.
6. Dans **Authentication > URL Configuration**, mets `http://localhost:3000` comme « Site URL », et ajoute `http://localhost:3000/**` dans « Redirect URLs » (tu ajouteras l'adresse en ligne plus tard).
7. Dans **Authentication > Sign In / Providers > Email**, mets la longueur minimum du mot de passe à **8**.
8. Dans **Authentication > Emails > Confirm signup**, remplace le lien du message par celui-ci (il marche même si on ouvre le mail sur un autre appareil ou dans l'appli mail du téléphone) :
   ```html
   <a href="{{ .SiteURL }}/auth/confirm?token_hash={{ .TokenHash }}&type=email">Activer mon compte</a>
   ```
9. Relance `npm run dev`. Les comptes fonctionnent.

> Astuce pendant les tests : dans **Authentication > Sign In / Providers > Email**, tu peux désactiver « Confirm email » pour ne pas avoir à cliquer sur un lien à chaque compte de test.

## Ajouter ou modifier des recettes

Les recettes d'exemple sont dans `data/recettes-exemple.json`. Après une modification :

```bash
npm run seed:generer
```

Cela régénère `supabase/seed.sql`, à relancer dans le SQL Editor de Supabase. Tu peux le relancer autant de fois que tu veux : les recettes déjà en base sont mises à jour.

Chaque recette a : un titre, une description, une **origine** (italienne, indienne…), une **difficulté** (`facile`, `moyen`, `avance`), un **temps** de préparation et de cuisson en minutes, un **coût par portion** en euros, des **régimes** compatibles (`vegetarien`, `vegan`, `halal`, `casher`, `sans_gluten`, `sans_lactose`) et, si elle s'y prête, un **objectif** (`prise_de_masse` ou `leger`), tous dans la liste `regimes`, des ingrédients et des étapes. Pense à réécrire les recettes avec tes mots et à indiquer le créateur d'origine dans `credit_source`.

## Organisation du code

| Dossier | Contenu |
| --- | --- |
| `src/app` | Les pages (une par dossier : `profil`, `connexion`…) |
| `src/components` | Les morceaux d'interface réutilisés (carte recette, filtres, navigation) |
| `src/lib` | La logique : lecture des recettes, profil, connexion à Supabase |
| `supabase` | Le schéma de la base et les recettes d'exemple |
| `data` | Les recettes d'exemple au format JSON |

## Données personnelles (RGPD)

Les régimes halal et casher révèlent une conviction religieuse, et « sans gluten » peut révéler une maladie : ce sont des données sensibles. Du coup :

- le régime n'est enregistré qu'avec une **case d'accord séparée**, non cochée par défaut, et la date de l'accord est gardée. Décocher la case efface le régime ;
- chacun peut **supprimer son compte** et toutes ses données depuis son profil ;
- la page **/confidentialite** explique tout cela. C'est un brouillon : les passages entre crochets (contact, responsable, durée de conservation) sont à compléter avant l'ouverture au public ;
- seule la personne concernée peut lire son profil, grâce aux règles de sécurité de la base (« Row Level Security »).

## Mettre en ligne (plus tard)

Le plus simple est [Vercel](https://vercel.com), gratuit pour un projet perso : on relie le dépôt GitHub, on ajoute les deux variables de `.env.local`, et c'est en ligne.

## Langues (traduction)

L'appli existe en français, anglais, espagnol, allemand, italien et portugais (liste dans `src/i18n/langues.ts`).
La langue suit celle du téléphone ; on peut la changer dans le Profil (gardée dans un cookie et dans `profils.langue`).

- Dans le code, tout texte affiché s'écrit en français dans `t("...")` (pages) ou `tt("...")` (listes de libellés).
- Après avoir ajouté des textes ou des recettes, lancer `GEMINI_API_KEY=... npm run traduire` :
  seul ce qui manque est traduit par Gemini (quelques centimes). `npm run traduire -- --verifier` liste ce qui manque.
- Traductions : `src/i18n/messages/<langue>.json` (interface, ingrédients, unités) et
  `data/traductions/recettes.<langue>.json` (titre, description, étapes). On peut les corriger à la main.
- Pour ajouter une langue : l'ajouter dans `src/i18n/langues.ts` et dans les imports de `src/i18n/serveur.ts`
  et `src/i18n/recettes.ts`, puis lancer `npm run traduire`.
