export function Bientot({ titre, texte }: { titre: string; texte: string }) {
  return (
    <div className="mx-auto flex max-w-md flex-col items-center gap-3 py-16 text-center">
      <h1 className="font-titre text-3xl font-extrabold">{titre}</h1>
      <p className="text-gris">{texte}</p>
      <p className="rounded-full bg-pousse-clair px-4 py-1.5 text-sm font-medium text-pousse-fonce">Bientôt disponible</p>
    </div>
  );
}
