-- =====================================================================
-- Schéma initial de l'application food
-- À coller dans Supabase > SQL Editor, puis « Run ».
-- =====================================================================

-- ---------------------------------------------------------------------
-- Listes de valeurs autorisées (gardées en un seul endroit)
-- ---------------------------------------------------------------------
-- Régimes (restrictions, cumulables) : vegetarien, vegan, halal, casher,
--           sans_gluten, sans_lactose
-- Objectifs (un seul à la fois) : prise_de_masse, leger
-- Une recette porte les deux sortes d'étiquettes dans sa colonne regimes.
-- Difficulté : facile, moyen, avance

create or replace function public.regimes_valides(valeurs text[])
returns boolean
language sql
immutable
as $$
  select valeurs <@ array[
    'vegetarien', 'vegan', 'halal', 'casher',
    'sans_gluten', 'sans_lactose', 'prise_de_masse', 'leger'
  ]::text[];
$$;

-- ---------------------------------------------------------------------
-- Profils : une ligne par utilisateur inscrit
-- ---------------------------------------------------------------------
create table public.profils (
  id                  uuid primary key references auth.users (id) on delete cascade,
  prenom              text check (char_length(prenom) <= 60),
  nb_personnes        smallint not null default 1 check (nb_personnes between 1 and 12),
  budget_hebdo_euros  numeric(6, 2) check (budget_hebdo_euros is null or budget_hebdo_euros between 0 and 2000),
  -- Restrictions alimentaires : données sensibles, stockées seulement avec consentement.
  regimes             text[] not null default '{}'
                      check (public.regimes_valides(regimes) and not regimes && array['prise_de_masse', 'leger']::text[]),
  regimes_consentement_le timestamptz,
  objectif            text check (objectif in ('prise_de_masse', 'leger')),
  -- Commerce choisi plus tard grâce à la géolocalisation
  code_postal         text check (code_postal ~ '^[0-9]{5}$'),
  cree_le             timestamptz not null default now(),
  modifie_le          timestamptz not null default now(),
  -- Pas de régime enregistré sans date de consentement.
  constraint regimes_avec_consentement
    check (cardinality(regimes) = 0 or regimes_consentement_le is not null)
);

comment on column public.profils.regimes is
  'Donnée sensible (RGPD) : halal et casher révèlent une conviction religieuse. Jamais exposée à d''autres utilisateurs.';

alter table public.profils enable row level security;

-- Chacun ne voit et ne modifie que son propre profil.
create policy "lire son profil" on public.profils
  for select using (auth.uid() = id);
create policy "créer son profil" on public.profils
  for insert with check (auth.uid() = id);
create policy "modifier son profil" on public.profils
  for update using (auth.uid() = id) with check (auth.uid() = id);

-- Crée automatiquement le profil quand quelqu'un s'inscrit.
create or replace function public.creer_profil()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profils (id, prenom)
  values (new.id, nullif(new.raw_user_meta_data ->> 'prenom', ''));
  return new;
end;
$$;

create trigger apres_inscription
  after insert on auth.users
  for each row execute function public.creer_profil();

-- Met à jour modifie_le à chaque changement.
create or replace function public.maj_modifie_le()
returns trigger
language plpgsql
as $$
begin
  new.modifie_le = now();
  return new;
end;
$$;

create trigger profils_modifie_le
  before update on public.profils
  for each row execute function public.maj_modifie_le();

-- ---------------------------------------------------------------------
-- Recettes
-- ---------------------------------------------------------------------
create table public.recettes (
  id                       uuid primary key default gen_random_uuid(),
  slug                     text not null unique check (slug ~ '^[a-z0-9-]+$'),
  titre                    text not null,
  description              text not null default '',
  origine                  text not null,          -- ex. italienne, indienne, japonaise
  difficulte               text not null check (difficulte in ('facile', 'moyen', 'avance')),
  temps_preparation_min    smallint not null check (temps_preparation_min >= 0),
  temps_cuisson_min        smallint not null default 0 check (temps_cuisson_min >= 0),
  temps_total_min          smallint generated always as (temps_preparation_min + temps_cuisson_min) stored,
  portions                 smallint not null default 2 check (portions between 1 and 12),
  cout_par_portion_euros   numeric(5, 2) not null check (cout_par_portion_euros >= 0),
  regimes                  text[] not null default '{}' check (public.regimes_valides(regimes)),
  etapes                   text[] not null default '{}',
  image_url                text,
  credit_source            text,                   -- créateur d'origine (TikTok, etc.)
  statut                   text not null default 'publiee' check (statut in ('brouillon', 'publiee')),
  auteur_id                uuid references auth.users (id) on delete set null,  -- recettes postées par les utilisateurs (V2)
  cree_le                  timestamptz not null default now()
);

create index recettes_origine_idx on public.recettes (origine);
create index recettes_temps_idx   on public.recettes (temps_total_min);
create index recettes_regimes_idx on public.recettes using gin (regimes);

alter table public.recettes enable row level security;

-- Tout le monde (même sans compte) peut lire les recettes publiées.
create policy "lire les recettes publiées" on public.recettes
  for select using (statut = 'publiee');

-- ---------------------------------------------------------------------
-- Ingrédients et lien recette <-> ingrédient
-- (servira à la liste de courses et à l'inventaire « placard »)
-- ---------------------------------------------------------------------
create table public.ingredients (
  id     uuid primary key default gen_random_uuid(),
  nom    text not null unique,
  rayon  text not null default 'epicerie'  -- fruits_legumes, frais, epicerie, boucherie, surgeles...
);

alter table public.ingredients enable row level security;
create policy "lire les ingrédients" on public.ingredients
  for select using (true);

create table public.recette_ingredients (
  recette_id     uuid not null references public.recettes (id) on delete cascade,
  ingredient_id  uuid not null references public.ingredients (id) on delete restrict,
  quantite       numeric(8, 2),
  unite          text,          -- g, ml, pièce, c. à soupe...
  precision      text,          -- « émincé », « facultatif »...
  ordre          smallint not null default 0,
  primary key (recette_id, ingredient_id)
);

alter table public.recette_ingredients enable row level security;
create policy "lire les ingrédients des recettes publiées" on public.recette_ingredients
  for select using (
    exists (
      select 1 from public.recettes r
      where r.id = recette_id and r.statut = 'publiee'
    )
  );

-- ---------------------------------------------------------------------
-- Droits d'accès pour l'appli (les nouveaux projets Supabase ne les
-- donnent plus automatiquement). Les règles RLS ci-dessus filtrent ensuite
-- ce que chacun voit.
-- ---------------------------------------------------------------------
grant usage on schema public to anon, authenticated;
grant select on public.recettes, public.ingredients, public.recette_ingredients to anon, authenticated;
grant select, insert, update on public.profils to authenticated;

-- ---------------------------------------------------------------------
-- Droit à l'effacement : chacun peut supprimer son propre compte.
-- Le profil part avec (on delete cascade). Aucune clé secrète nécessaire.
-- ---------------------------------------------------------------------
create or replace function public.supprimer_mon_compte()
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if auth.uid() is null then
    raise exception 'Non connecté';
  end if;
  delete from auth.users where id = auth.uid();
end;
$$;

revoke all on function public.supprimer_mon_compte() from public, anon;
grant execute on function public.supprimer_mon_compte() to authenticated;
