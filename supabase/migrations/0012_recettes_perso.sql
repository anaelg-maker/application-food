-- Recettes ajoutées par un utilisateur (lien ou photo, lues par l'IA). Visibles par lui seul.
create table public.recettes_perso (
  id                     uuid primary key default gen_random_uuid(),
  utilisateur_id         uuid not null references auth.users (id) on delete cascade,
  titre                  text not null check (char_length(titre) between 1 and 120),
  description            text check (char_length(description) <= 400),
  origine                text check (char_length(origine) <= 40),
  difficulte             text not null default 'facile' check (difficulte in ('facile', 'moyen', 'avance')),
  type_repas             text not null default 'plat'
                         check (type_repas in ('petit_dejeuner', 'plat', 'gouter', 'encas', 'dessert', 'boisson')),
  temps_preparation_min  smallint not null default 0 check (temps_preparation_min between 0 and 1440),
  temps_cuisson_min      smallint not null default 0 check (temps_cuisson_min between 0 and 1440),
  portions               smallint not null default 2 check (portions between 1 and 50),
  ingredients            jsonb not null default '[]'::jsonb check (jsonb_typeof(ingredients) = 'array'),
  etapes                 text[] not null default '{}' check (cardinality(etapes) <= 40),
  source_url             text check (char_length(source_url) <= 500),
  credit_source          text check (char_length(credit_source) <= 120),
  cree_le                timestamptz not null default now()
);

create index recettes_perso_utilisateur on public.recettes_perso (utilisateur_id, cree_le desc);

alter table public.recettes_perso enable row level security;
create policy "lire ses recettes" on public.recettes_perso for select using (auth.uid() = utilisateur_id);
create policy "ajouter ses recettes" on public.recettes_perso for insert with check (auth.uid() = utilisateur_id);
create policy "supprimer ses recettes" on public.recettes_perso for delete using (auth.uid() = utilisateur_id);
grant select, insert, delete on public.recettes_perso to authenticated;
