"use client";

import { useActionState } from "react";
import type { EtatFormulaire } from "@/app/compte/actions";
import { useT } from "@/i18n/client";

type Action = (etat: EtatFormulaire, form: FormData) => Promise<EtatFormulaire>;

// Formulaire commun : affiche l'erreur ou le message renvoyé par le serveur.
export function Formulaire({
  action,
  boutonTexte,
  danger = false,
  children,
}: {
  action: Action;
  boutonTexte: string;
  danger?: boolean;
  children: React.ReactNode;
}) {
  const [etat, envoyer, enCours] = useActionState(action, {});
  const t = useT();
  return (
    <form action={envoyer} className="flex flex-col gap-5">
      {children}
      {etat.erreur && (
        <p role="alert" className="rounded-xl bg-terracotta-clair px-4 py-3 text-sm text-terracotta">
          {t(etat.erreur)}
        </p>
      )}
      {etat.message && (
        <p role="status" className="rounded-xl bg-pousse-clair px-4 py-3 text-sm text-pousse-fonce">
          {t(etat.message)}
        </p>
      )}
      <button
        type="submit"
        disabled={enCours}
        className={`min-h-12 rounded-full px-6 font-semibold text-white transition disabled:opacity-60 ${
          danger ? "bg-terracotta hover:brightness-90" : "bg-sauge hover:bg-sauge-fonce"
        }`}
      >
        {enCours ? t("Un instant…") : t(boutonTexte)}
      </button>
    </form>
  );
}

export function Champ({
  label,
  aide,
  ...props
}: React.InputHTMLAttributes<HTMLInputElement> & { label: string; aide?: string; name: string }) {
  const id = `champ-${props.name}`;
  const t = useT();
  return (
    <div className="flex flex-col gap-1.5">
      <label htmlFor={id} className="text-sm font-medium">
        {t(label)}
      </label>
      <input
        id={id}
        {...props}
        placeholder={props.placeholder && t(props.placeholder)}
        aria-describedby={aide ? `${id}-aide` : undefined}
        className="h-12 rounded-xl border border-trait bg-carte px-4 text-base focus:border-sauge"
      />
      {aide && (
        <p id={`${id}-aide`} className="text-sm text-gris">
          {t(aide)}
        </p>
      )}
    </div>
  );
}
