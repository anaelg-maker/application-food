// Affiché tout de suite pendant le chargement d'une page, pour que chaque clic réagisse.
export function Squelette({ cartes = 3 }: { cartes?: number }) {
  return (
    <div className="flex animate-pulse flex-col gap-6 motion-reduce:animate-none" aria-busy="true" aria-label="Chargement">
      <div className="flex flex-col gap-2">
        <div className="h-9 w-2/3 rounded-xl bg-creme-fonce" />
        <div className="h-5 w-1/2 rounded-xl bg-creme-fonce" />
      </div>
      <div className="h-12 rounded-full bg-creme-fonce" />
      <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-3">
        {Array.from({ length: cartes }, (_, i) => (
          <div key={i} className="h-56 rounded-carte bg-creme-fonce" />
        ))}
      </div>
    </div>
  );
}
