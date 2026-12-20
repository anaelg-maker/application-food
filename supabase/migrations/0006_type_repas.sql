-- Type de repas, pour filtrer : petit-déjeuner, plat, goûter, encas, dessert, boisson.
alter table public.recettes
  add column if not exists type_repas text not null default 'plat'
    check (type_repas in ('petit_dejeuner', 'plat', 'gouter', 'encas', 'dessert', 'boisson'));

create index if not exists recettes_type_repas_idx on public.recettes (type_repas);
