import { NOM_APPLI } from "@/lib/appli";

// Symbole du logo (piste « bol fumant », version A crème, choisie par anaël le 21/12).
// Le nom est écrit en texte à côté : il suffit de changer NOM_APPLI pour le changer partout.
export function SymboleLogo({ className = "size-9" }: { className?: string }) {
  return (
    <svg viewBox="0 0 100 100" className={className} aria-hidden="true">
      <rect width="100" height="100" rx="23" fill="#FFF5E6" />
      <path d="M37 40 C33 34 41 30 37 23" stroke="#4CC24A" strokeWidth="5" strokeLinecap="round" fill="none" />
      <path d="M50 40 C46 33 54 29 50 20" stroke="#8BD33C" strokeWidth="5" strokeLinecap="round" fill="none" />
      <path d="M63 40 C59 34 67 30 63 23" stroke="#4CC24A" strokeWidth="5" strokeLinecap="round" fill="none" />
      <path d="M18 50 H82 A32 30 0 0 1 18 50 Z" fill="#FF8A00" />
      <rect x="14" y="45" width="72" height="9" rx="4.5" fill="#E0301E" />
      <path d="M38 63 Q50 73 62 63" stroke="#FFF5E6" strokeWidth="5" strokeLinecap="round" fill="none" />
    </svg>
  );
}

export function Logo() {
  return (
    <span className="inline-flex items-center gap-2">
      <SymboleLogo className="size-9 rounded-[10px] shadow-[0_2px_6px_rgba(42,31,20,0.15)]" />
      <span className="font-titre text-2xl font-extrabold lowercase tracking-tight text-encre">{NOM_APPLI}</span>
    </span>
  );
}
