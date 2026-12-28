-- Appareils de cuisine de la personne (four, micro_ondes, air_fryer, mixeur).
-- null = pas encore renseigné : toutes les recettes restent visibles.
alter table public.profils add column if not exists equipements text[];
alter table public.profils drop constraint if exists equipements_valides;
alter table public.profils add constraint equipements_valides
  check (equipements is null or equipements <@ array['four', 'micro_ondes', 'air_fryer', 'mixeur']::text[]);
