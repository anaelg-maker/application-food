-- Connexion avec Google : prénom repris de Google (given_name / name) et provenance des pubs.
create or replace function public.creer_profil()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profils (id, prenom)
  values (
    new.id,
    left(nullif(coalesce(
      nullif(new.raw_user_meta_data ->> 'prenom', ''),
      nullif(new.raw_user_meta_data ->> 'given_name', ''),
      split_part(coalesce(new.raw_user_meta_data ->> 'full_name', new.raw_user_meta_data ->> 'name', ''), ' ', 1)
    ), ''), 60)
  );
  insert into public.inscriptions_pub (utilisateur_id, etiquette)
  select new.id, e.etiquette from public.etiquettes_pub e
  where e.etiquette = new.raw_user_meta_data ->> 'de';
  return new;
end;
$$;

-- Après une première connexion Google : note l'étiquette de pub du compte qui vient d'être créé
-- (moins d'une heure), une seule fois.
create or replace function public.noter_provenance(e text)
returns void
language sql
security definer
set search_path = ''
as $$
  insert into public.inscriptions_pub (utilisateur_id, etiquette)
  select u.id, e from auth.users u
  where u.id = auth.uid()
    and u.created_at > now() - interval '1 hour'
    and exists (select 1 from public.etiquettes_pub where etiquette = e)
  on conflict (utilisateur_id) do nothing;
$$;
revoke execute on function public.noter_provenance(text) from public, anon;
grant execute on function public.noter_provenance(text) to authenticated;
