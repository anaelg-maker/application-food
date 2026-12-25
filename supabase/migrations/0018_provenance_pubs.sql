-- Provenance des inscriptions pour les tests de pub (liens https://www.yummizy.com/?de=insta-etudiants…).
-- Rien n'est envoyé aux publicitaires : seulement une étiquette de campagne, gardée chez nous.

-- Étiquettes acceptées (en ajouter une : insert into public.etiquettes_pub values ('nouvelle')).
create table if not exists public.etiquettes_pub (etiquette text primary key);
insert into public.etiquettes_pub values ('insta-etudiants'), ('insta-placard'), ('fb-parents'), ('fb-placard')
on conflict do nothing;

-- Compteur anonyme : nombre d'arrivées par étiquette et par jour (aucune donnée sur la personne).
create table if not exists public.arrivees_pub (
  jour date not null default current_date,
  etiquette text not null references public.etiquettes_pub,
  nombre integer not null default 0,
  primary key (jour, etiquette)
);

-- Étiquette de la pub d'où vient un compte. Supprimée avec le compte.
create table if not exists public.inscriptions_pub (
  utilisateur_id uuid primary key references auth.users on delete cascade,
  etiquette text not null references public.etiquettes_pub,
  inscrit_le timestamptz not null default now()
);

-- Personne ne lit ces tables depuis l'appli : RLS sans aucune règle.
alter table public.etiquettes_pub enable row level security;
alter table public.arrivees_pub enable row level security;
alter table public.inscriptions_pub enable row level security;

-- Compte une arrivée (appelé par le serveur du site). Ignore les étiquettes inconnues.
create or replace function public.compter_arrivee(e text)
returns void
language sql
security definer
set search_path = ''
as $$
  insert into public.arrivees_pub (jour, etiquette, nombre)
  select (now() at time zone 'Europe/Paris')::date, e, 1
  where exists (select 1 from public.etiquettes_pub where etiquette = e)
  on conflict (jour, etiquette) do update set nombre = public.arrivees_pub.nombre + 1;
$$;
revoke execute on function public.compter_arrivee(text) from public;
grant execute on function public.compter_arrivee(text) to anon, authenticated;

-- À l'inscription : profil + étiquette de pub éventuelle (passée dans les métadonnées « de »).
create or replace function public.creer_profil()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profils (id, prenom)
  values (new.id, nullif(new.raw_user_meta_data ->> 'prenom', ''));
  insert into public.inscriptions_pub (utilisateur_id, etiquette)
  select new.id, e.etiquette from public.etiquettes_pub e
  where e.etiquette = new.raw_user_meta_data ->> 'de';
  return new;
end;
$$;

-- Bilan par jour et par étiquette : arrivées, inscriptions, taux.
create or replace view public.bilan_pubs with (security_invoker = true) as
select coalesce(a.jour, i.jour) as jour,
       coalesce(a.etiquette, i.etiquette) as etiquette,
       coalesce(a.nombre, 0) as arrivees,
       coalesce(i.nombre, 0) as inscriptions,
       case when coalesce(a.nombre, 0) > 0 then round(100.0 * coalesce(i.nombre, 0) / a.nombre, 1) end as taux_pourcent
from public.arrivees_pub a
full join (
  select (inscrit_le at time zone 'Europe/Paris')::date as jour, etiquette, count(*)::int as nombre
  from public.inscriptions_pub group by 1, 2
) i on i.jour = a.jour and i.etiquette = a.etiquette;
revoke all on public.bilan_pubs from anon, authenticated;
