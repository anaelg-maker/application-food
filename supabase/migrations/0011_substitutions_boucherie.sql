-- Remplacements d'ingrédients selon le régime : [{"remplace": "Speck", "par": "Dinde fumée", "regimes": ["halal", "casher"]}]
alter table public.recettes
  add column if not exists substitutions jsonb not null default '[]'::jsonb
  check (jsonb_typeof(substitutions) = 'array');

-- Boucherie à part (halal ou casher) pour la viande, en plus du magasin principal.
alter table public.profils
  add column if not exists boucherie_osm_id text check (boucherie_osm_id is null or char_length(boucherie_osm_id) <= 40),
  add column if not exists boucherie_nom text check (boucherie_nom is null or char_length(boucherie_nom) <= 120),
  add column if not exists boucherie_adresse text check (boucherie_adresse is null or char_length(boucherie_adresse) <= 200);
