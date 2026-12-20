// Les clés Supabase viennent du fichier .env.local (voir .env.example).
export const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL ?? "";
export const supabaseKey = process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY ?? "";

// Tant que Supabase n'est pas branché, l'appli affiche les recettes d'exemple
// et les pages de compte expliquent comment le connecter.
export const supabaseEstConfigure = Boolean(supabaseUrl && supabaseKey);
