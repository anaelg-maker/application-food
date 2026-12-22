-- Sécurité (conseils Supabase, 23/12) : chemin de recherche fixe et fonction de déclencheur non appelable par l'API.
alter function public.regimes_valides(text[]) set search_path = public;
alter function public.maj_modifie_le() set search_path = public;
revoke execute on function public.creer_profil() from anon, authenticated, public;
grant execute on function public.creer_profil() to supabase_auth_admin;
