-- =====================================================================
-- Onglet « Semaine » : les recettes que chacun choisit pour sa semaine.
-- À coller dans Supabase > SQL Editor, puis « Run ».
-- =====================================================================

create table public.semaine_recettes (
  utilisateur_id  uuid not null references auth.users (id) on delete cascade,
  semaine         date not null,   -- le lundi de la semaine
  recette_slug    text not null references public.recettes (slug) on update cascade on delete cascade,
  portions        smallint not null default 2 check (portions between 1 and 24),
  ajoute_le       timestamptz not null default now(),
  primary key (utilisateur_id, semaine, recette_slug),
  check (extract(isodow from semaine) = 1)
);

alter table public.semaine_recettes enable row level security;

-- Chacun ne voit et ne modifie que sa propre semaine.
create policy "lire sa semaine" on public.semaine_recettes
  for select using (auth.uid() = utilisateur_id);
create policy "ajouter à sa semaine" on public.semaine_recettes
  for insert with check (auth.uid() = utilisateur_id);
create policy "modifier sa semaine" on public.semaine_recettes
  for update using (auth.uid() = utilisateur_id) with check (auth.uid() = utilisateur_id);
create policy "retirer de sa semaine" on public.semaine_recettes
  for delete using (auth.uid() = utilisateur_id);

grant select, insert, update, delete on public.semaine_recettes to authenticated;

-- ---------------------------------------------------------------------
-- Crédits : créateur d'origine de la recette et source de la photo
-- (photo libre de droits : Unsplash, Pexels, Wikimedia...)
-- ---------------------------------------------------------------------
alter table public.recettes
  add column credit_source_url text,      -- lien vers la vidéo ou le compte d'origine
  add column image_credit      text,      -- auteur de la photo
  add column image_source_url  text;      -- page d'origine de la photo (licence)
