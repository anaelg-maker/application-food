import { supabaseEstConfigure } from "@/lib/supabase/config";

export function AvertissementSupabase() {
  if (supabaseEstConfigure) return null;
  return (
    <p className="rounded-xl border border-dashed border-terracotta bg-terracotta-clair/50 px-4 py-3 text-sm text-terracotta">
      Mode démo : les comptes seront actifs dès que Supabase sera branché (voir le README du projet).
    </p>
  );
}
