-- =====================================================================
-- Magasin choisi par chaque personne pour ses courses.
-- On garde le magasin (lieu public), jamais la position de la personne.
-- =====================================================================

alter table public.profils
  add column magasin_osm_id    text,            -- identifiant OpenStreetMap (ex. node/123456)
  add column magasin_nom       text check (char_length(magasin_nom) <= 120),
  add column magasin_enseigne  text check (char_length(magasin_enseigne) <= 60),
  add column magasin_adresse   text check (char_length(magasin_adresse) <= 200),
  add column magasin_lat       double precision check (magasin_lat between -90 and 90),
  add column magasin_lon       double precision check (magasin_lon between -180 and 180);
