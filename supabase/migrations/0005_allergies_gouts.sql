-- =====================================================================
-- Allergies / intolérances (données de santé : avec consentement séparé)
-- et goûts (aliments évités, cuisines préférées).
-- =====================================================================

alter table public.profils
  add column if not exists allergies text[] not null default '{}'
    check (allergies <@ array[
      'gluten', 'crustaces', 'oeufs', 'poissons', 'arachides', 'soja', 'lait',
      'fruits_a_coque', 'celeri', 'moutarde', 'sesame', 'sulfites', 'lupin', 'mollusques'
    ]::text[]),
  add column if not exists allergies_consentement_le timestamptz,
  add column if not exists aliments_evites text[] not null default '{}'
    check (cardinality(aliments_evites) <= 30),
  add column if not exists cuisines_preferees text[] not null default '{}'
    check (cardinality(cuisines_preferees) <= 20);

alter table public.profils
  add constraint allergies_avec_consentement
    check (cardinality(allergies) = 0 or allergies_consentement_le is not null);

comment on column public.profils.allergies is
  'Donnée de santé (RGPD art. 9) : enregistrée seulement avec consentement explicite. Jamais visible par d''autres.';
