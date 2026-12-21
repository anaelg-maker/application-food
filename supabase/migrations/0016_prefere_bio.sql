-- Préférence bio : les produits bio seront privilégiés dans le drive.
alter table public.profils add column if not exists prefere_bio boolean not null default false;
