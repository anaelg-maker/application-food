-- Indique si les calories et macros sont une estimation (true) ou les chiffres du créateur (false).
alter table public.recettes
  add column if not exists macros_estimees boolean not null default true;
