// RAG (kant-en-klare opmaak): de vacatures waar het antwoord op gebaseerd is, onder het antwoord in de chat
export default function BronnenLijst({ bronnen }: { bronnen: string[] }) {
    if (bronnen.length === 0) {
        return <p className="text-xs text-gray-500">Niets gevonden in je opgeslagen vacatureteksten.</p>;
    }

    return (
        <div className="mt-2 border-t border-gray-200 pt-2 text-xs text-gray-600">
            <p className="font-semibold">Bronnen</p>
            <ul className="mt-1 flex flex-wrap gap-1">
                {bronnen.map((bron) => (
                    <li key={bron} className="rounded-full bg-white px-2 py-0.5 ring-1 ring-gray-200">
                        {bron}
                    </li>
                ))}
            </ul>
        </div>
    );
}
