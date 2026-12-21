-- Dépenses de courses saisies par l'utilisateur (montant tapé ou lu sur la photo du ticket).
-- On ne garde que le montant, la date et le magasin : jamais la photo du ticket.
create table public.depenses (
  id              uuid primary key default gen_random_uuid(),
  utilisateur_id  uuid not null default auth.uid() references auth.users (id) on delete cascade,
  montant         numeric(10, 2) not null check (montant > 0 and montant < 10000),
  achete_le       date not null default current_date,
  magasin         text check (char_length(magasin) <= 120),
  source          text not null default 'saisie' check (source in ('saisie', 'ticket')),
  cree_le         timestamptz not null default now()
);

create index depenses_utilisateur on public.depenses (utilisateur_id, achete_le desc);

alter table public.depenses enable row level security;
create policy "lire ses depenses" on public.depenses for select using (auth.uid() = utilisateur_id);
create policy "ajouter ses depenses" on public.depenses for insert with check (auth.uid() = utilisateur_id);
create policy "supprimer ses depenses" on public.depenses for delete using (auth.uid() = utilisateur_id);
grant select, insert, delete on public.depenses to authenticated;
