-- Calories et macros estimées par portion (surtout pour prise de masse et léger).
alter table public.recettes
  add column if not exists kcal_par_portion smallint check (kcal_par_portion between 0 and 5000),
  add column if not exists proteines_g numeric(5, 1) check (proteines_g >= 0),
  add column if not exists glucides_g numeric(5, 1) check (glucides_g >= 0),
  add column if not exists lipides_g numeric(5, 1) check (lipides_g >= 0);
