-- =====================================================================
-- Onglet « Placard » : ce que chacun a déjà chez soi.
-- À coller dans Supabase > SQL Editor, puis « Run ».
-- =====================================================================

create table public.placard (
  utilisateur_id  uuid not null references auth.users (id) on delete cascade,
  nom             text not null check (char_length(nom) between 1 and 80),
  ajoute_le       timestamptz not null default now(),
  primary key (utilisateur_id, nom)
);

alter table public.placard enable row level security;

create policy "lire son placard" on public.placard
  for select using (auth.uid() = utilisateur_id);
create policy "remplir son placard" on public.placard
  for insert with check (auth.uid() = utilisateur_id);
create policy "vider son placard" on public.placard
  for delete using (auth.uid() = utilisateur_id);

grant select, insert, delete on public.placard to authenticated;
