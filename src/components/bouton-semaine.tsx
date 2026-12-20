"use client";

import { useFormStatus } from "react-dom";

// Bouton qui montre « Un instant… » pendant l'envoi.
export function BoutonEnvoi({
  children,
  enCours = "Un instant…",
  className = "",
  disabled,
  ...props
}: React.ButtonHTMLAttributes<HTMLButtonElement> & { enCours?: string }) {
  const { pending } = useFormStatus();
  return (
    <button {...props} type="submit" disabled={pending || disabled} className={`disabled:opacity-60 ${className}`}>
      {pending ? enCours : children}
    </button>
  );
}
