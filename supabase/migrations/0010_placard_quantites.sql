-- Quantités dans le placard (ex. 200 g de farine). Vide = « j'en ai », sans savoir combien.
alter table public.placard
  add column if not exists quantite numeric(10, 2) check (quantite is null or quantite > 0),
  add column if not exists unite text check (unite is null or char_length(unite) <= 20);

create policy "modifier son placard" on public.placard
  for update using (auth.uid() = utilisateur_id) with check (auth.uid() = utilisateur_id);
grant update on public.placard to authenticated;
