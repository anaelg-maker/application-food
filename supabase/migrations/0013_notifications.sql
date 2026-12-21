-- Téléphones qui ont accepté les notifications (appli Android / iOS).
-- Un utilisateur peut avoir plusieurs téléphones ; un jeton n'appartient qu'à un téléphone.
create table public.appareils_notifications (
  jeton           text primary key check (char_length(jeton) between 10 and 4096),
  utilisateur_id  uuid not null references auth.users (id) on delete cascade,
  plateforme      text not null check (plateforme in ('android', 'ios')),
  cree_le         timestamptz not null default now(),
  vu_le           timestamptz not null default now()
);

create index appareils_notifications_utilisateur on public.appareils_notifications (utilisateur_id);

alter table public.appareils_notifications enable row level security;
create policy "lire ses appareils" on public.appareils_notifications for select using (auth.uid() = utilisateur_id);
create policy "ajouter ses appareils" on public.appareils_notifications for insert with check (auth.uid() = utilisateur_id);
create policy "modifier ses appareils" on public.appareils_notifications for update
  using (auth.uid() = utilisateur_id) with check (auth.uid() = utilisateur_id);
create policy "supprimer ses appareils" on public.appareils_notifications for delete using (auth.uid() = utilisateur_id);
grant select, insert, update, delete on public.appareils_notifications to authenticated;
grant select, delete on public.appareils_notifications to service_role;
