// Icônes au trait fin et arrondi, dessinées à la main pour rester légères.
type Props = { className?: string };

const base = {
  fill: "none",
  stroke: "currentColor",
  strokeWidth: 1.8,
  strokeLinecap: "round" as const,
  strokeLinejoin: "round" as const,
  viewBox: "0 0 24 24",
  "aria-hidden": true,
};

export const IconeRecettes = ({ className = "size-6" }: Props) => (
  <svg {...base} className={className}>
    <path d="M4 11h16a8 8 0 0 1-16 0Z" />
    <path d="M9 7c0-1.5 1-2 1-3.5M14 7c0-1.5 1-2 1-3.5" />
  </svg>
);

export const IconeSemaine = ({ className = "size-6" }: Props) => (
  <svg {...base} className={className}>
    <rect x="3.5" y="5" width="17" height="15" rx="3" />
    <path d="M3.5 10h17M8 3v4M16 3v4" />
  </svg>
);

export const IconeCourses = ({ className = "size-6" }: Props) => (
  <svg {...base} className={className}>
    <path d="M5 8h14l-1.2 10.2a2 2 0 0 1-2 1.8H8.2a2 2 0 0 1-2-1.8Z" />
    <path d="M9 8V6.5a3 3 0 0 1 6 0V8" />
  </svg>
);

export const IconePlacard = ({ className = "size-6" }: Props) => (
  <svg {...base} className={className}>
    <rect x="4" y="3.5" width="16" height="17" rx="2.5" />
    <path d="M12 3.5v17M9.5 11v2M14.5 11v2" />
  </svg>
);

export const IconeProfil = ({ className = "size-6" }: Props) => (
  <svg {...base} className={className}>
    <circle cx="12" cy="8.5" r="3.5" />
    <path d="M5 20c1.2-3.5 4-5 7-5s5.8 1.5 7 5" />
  </svg>
);

export const IconeHorloge = ({ className = "size-4" }: Props) => (
  <svg {...base} className={className}>
    <circle cx="12" cy="12" r="8.5" />
    <path d="M12 7.5V12l3 2" />
  </svg>
);

export const IconeEuro = ({ className = "size-4" }: Props) => (
  <svg {...base} className={className}>
    <path d="M17 6.5A6.5 6.5 0 1 0 17 17.5M5 10.5h8M5 13.5h8" />
  </svg>
);

export const IconeToque = ({ className = "size-4" }: Props) => (
  <svg {...base} className={className}>
    <path d="M7 14.5a4 4 0 1 1 2-7.4 4 4 0 0 1 6 0 4 4 0 1 1 2 7.4V19H7Z" />
    <path d="M7 16.5h10" />
  </svg>
);

export const IconeLoupe = ({ className = "size-5" }: Props) => (
  <svg {...base} className={className}>
    <circle cx="11" cy="11" r="6.5" />
    <path d="m16 16 4 4" />
  </svg>
);

export const IconeRetour = ({ className = "size-5" }: Props) => (
  <svg {...base} className={className}>
    <path d="M15 5 8 12l7 7" />
  </svg>
);

export const IconeCoche = ({ className = "size-5" }: Props) => (
  <svg {...base} className={className}>
    <path d="m5 12.5 4.5 4.5L19 7.5" />
  </svg>
);

export const IconeCoeur = ({ className = "size-5", plein = false }: Props & { plein?: boolean }) => (
  <svg {...base} fill={plein ? "currentColor" : "none"} className={className}>
    <path d="M12 20s-7-4.4-7-10a4 4 0 0 1 7-2.6A4 4 0 0 1 19 10c0 5.6-7 10-7 10Z" />
  </svg>
);

export const IconeEtoile = ({ className = "size-5", plein = false }: Props & { plein?: boolean }) => (
  <svg {...base} fill={plein ? "currentColor" : "none"} className={className}>
    <path d="m12 3.5 2.6 5.3 5.8.8-4.2 4.1 1 5.8-5.2-2.7-5.2 2.7 1-5.8-4.2-4.1 5.8-.8Z" />
  </svg>
);
