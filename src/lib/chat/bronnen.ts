// RAG (kant-en-klaar): van de opgehaalde chunks een lijst met unieke bronnen maken, voor in de chat.
// Gebruik deze functie in de route en in ToolWeergave.
export function bronnenUit(chunks: { functietitel: string; bedrijf: string | null }[]) {
    return [...new Set(chunks.map((chunk) => `${chunk.functietitel} bij ${chunk.bedrijf ?? 'onbekend bedrijf'}`))];
}
