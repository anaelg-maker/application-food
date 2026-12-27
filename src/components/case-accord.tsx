import type { ReactNode } from "react";

// Case d'accord RGPD (régime, allergies), bien visible : des amis d'anaël ne la voyaient pas.
// Elle n'est jamais cochée d'avance. Dès qu'un choix est coché au-dessus et que l'accord manque,
// le cadre passe en rouge vif ; une fois l'accord donné, il passe au vert.
const URGENT = {
  regimes:
    "[fieldset:has(input[name=regimes]:checked)_&:not(:has(:checked))]:border-sauge [fieldset:has(input[name=regimes]:checked)_&:not(:has(:checked))]:bg-sauge-clair [fieldset:has(input[name=regimes]:checked)_&:not(:has(:checked))]:ring-4 [fieldset:has(input[name=regimes]:checked)_&:not(:has(:checked))]:ring-sauge/20",
  allergies:
    "[fieldset:has(input[name=allergies]:checked)_&:not(:has(:checked))]:border-sauge [fieldset:has(input[name=allergies]:checked)_&:not(:has(:checked))]:bg-sauge-clair [fieldset:has(input[name=allergies]:checked)_&:not(:has(:checked))]:ring-4 [fieldset:has(input[name=allergies]:checked)_&:not(:has(:checked))]:ring-sauge/20",
};

export function CaseAccord({
  name,
  pour,
  coche,
  titre,
  titreOk,
  children,
}: {
  name: string;
  pour: keyof typeof URGENT;
  coche: boolean;
  titre: string;
  titreOk: string;
  children: ReactNode;
}) {
  return (
    <label
      className={`group flex cursor-pointer items-start gap-3 rounded-xl border-2 border-sauge/50 bg-carte p-4 text-sm transition-colors has-[:checked]:border-pousse has-[:checked]:bg-pousse-clair ${URGENT[pour]}`}
    >
      <input type="checkbox" name={name} value="oui" defaultChecked={coche} className="mt-0.5 size-6 shrink-0 accent-sauge" />
      <span className="flex flex-col gap-1">
        <strong className="text-base font-extrabold text-sauge group-has-[:checked]:hidden">{titre}</strong>
        <strong className="hidden text-base font-extrabold text-pousse-fonce group-has-[:checked]:inline">{titreOk}</strong>
        <span>{children}</span>
      </span>
    </label>
  );
}
