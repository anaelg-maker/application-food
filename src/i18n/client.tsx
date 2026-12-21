"use client";

import { createContext, useContext, useMemo } from "react";
import { creerTraducteur, localeDe, LANGUE_PAR_DEFAUT, type Langue, type Messages } from "./langues";

const ContexteLangue = createContext<{ langue: Langue; messages: Messages }>({
  langue: LANGUE_PAR_DEFAUT,
  messages: {},
});

export function FournisseurLangue({
  langue,
  messages,
  children,
}: {
  langue: Langue;
  messages: Messages;
  children: React.ReactNode;
}) {
  const valeur = useMemo(() => ({ langue, messages }), [langue, messages]);
  return <ContexteLangue.Provider value={valeur}>{children}</ContexteLangue.Provider>;
}

export function useT() {
  const { messages } = useContext(ContexteLangue);
  return useMemo(() => creerTraducteur(messages), [messages]);
}

export function useLangue() {
  const { langue } = useContext(ContexteLangue);
  return { langue, locale: localeDe(langue) };
}
