"use client";

import { useFormStatus } from "react-dom";
import { useT } from "@/i18n/client";

// Bouton qui montre « Un instant… » pendant l'envoi.
export function BoutonEnvoi({
  children,
  enCours,
  className = "",
  disabled,
  ...props
}: React.ButtonHTMLAttributes<HTMLButtonElement> & { enCours?: string }) {
  const { pending } = useFormStatus();
  const t = useT();
  return (
    <button {...props} type="submit" disabled={pending || disabled} className={`disabled:opacity-60 ${className}`}>
      {pending ? (enCours ? t(enCours) : t("Un instant…")) : children}
    </button>
  );
}
