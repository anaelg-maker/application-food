-- Langue choisie dans l'appli (fr, en, es, de, it, pt…), pour les notifications envoyées sans visiteur.
alter table public.profils add column if not exists langue text
  check (langue is null or langue ~ '^[a-z]{2}$');

-- Le rappel de la semaine (clé secrète) lit la langue de chaque personne.
grant select (id, langue) on public.profils to service_role;
