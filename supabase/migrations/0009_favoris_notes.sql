-- =====================================================================
-- Favoris, recettes faites et notes.
-- Une note n'est possible que si la personne a indiqué avoir fait la recette.
-- =====================================================================

create table public.favoris (
  utilisateur_id  uuid not null references auth.users (id) on delete cascade,
  recette_slug    text not null references public.recettes (slug) on update cascade on delete cascade,
  ajoute_le       timestamptz not null default now(),
  primary key (utilisateur_id, recette_slug)
);

create table public.recettes_faites (
  utilisateur_id  uuid not null references auth.users (id) on delete cascade,
  recette_slug    text not null references public.recettes (slug) on update cascade on delete cascade,
  faite_le        timestamptz not null default now(),
  primary key (utilisateur_id, recette_slug)
);

create table public.notes (
  utilisateur_id  uuid not null,
  recette_slug    text not null,
  note            smallint not null check (note between 1 and 5),
  mise_le         timestamptz not null default now(),
  primary key (utilisateur_id, recette_slug),
  -- Pas de note sans « je l'ai faite » ; si on l'efface, la note part avec.
  foreign key (utilisateur_id, recette_slug)
    references public.recettes_faites (utilisateur_id, recette_slug) on update cascade on delete cascade
);

alter table public.favoris enable row level security;
alter table public.recettes_faites enable row level security;
alter table public.notes enable row level security;

create policy "lire ses favoris" on public.favoris for select using (auth.uid() = utilisateur_id);
create policy "ajouter un favori" on public.favoris for insert with check (auth.uid() = utilisateur_id);
create policy "retirer un favori" on public.favoris for delete using (auth.uid() = utilisateur_id);

create policy "lire ses recettes faites" on public.recettes_faites for select using (auth.uid() = utilisateur_id);
create policy "dire qu'on l'a faite" on public.recettes_faites for insert with check (auth.uid() = utilisateur_id);
create policy "retirer une recette faite" on public.recettes_faites for delete using (auth.uid() = utilisateur_id);

create policy "lire ses notes" on public.notes for select using (auth.uid() = utilisateur_id);
create policy "noter" on public.notes for insert with check (auth.uid() = utilisateur_id);
create policy "changer sa note" on public.notes for update using (auth.uid() = utilisateur_id) with check (auth.uid() = utilisateur_id);
create policy "retirer sa note" on public.notes for delete using (auth.uid() = utilisateur_id);

grant select, insert, delete on public.favoris to authenticated;
grant select, insert, delete on public.recettes_faites to authenticated;
grant select, insert, update, delete on public.notes to authenticated;

-- Moyenne des notes par recette, visible de tous, sans dire qui a noté quoi.
create or replace function public.notes_moyennes()
returns table (recette_slug text, moyenne numeric, nombre integer)
language sql
stable
security definer
set search_path = ''
as $$
  select n.recette_slug, round(avg(n.note)::numeric, 1), count(*)::integer
  from public.notes n
  group by n.recette_slug;
$$;

revoke all on function public.notes_moyennes() from public;
grant execute on function public.notes_moyennes() to anon, authenticated;
