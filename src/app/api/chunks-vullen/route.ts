// RAG: tijdelijke Route Handler die chunks berekent voor vacatures die al waren opgeslagen. Open /api/chunks-vullen in de browser.
import { connection } from 'next/server';

export async function GET() {
    // Altijd bij een request uitvoeren, nooit vooraf tijdens de build
    await connection();

    // Alleen lokaal te gebruiken, niet in productie
    if (process.env.NODE_ENV !== 'development') {
        return new Response('Niet beschikbaar', { status: 404 });
    }

    // TODO: haal alle vacatures op die nog geen chunks hebben
    // TODO: indexeer elke vacature met je functie indexeerVacature() uit src/lib/vacature/chunks.ts
    // TODO: geef terug hoeveel vacatures en chunks er zijn bijgewerkt

    return Response.json({ bijgewerkt: 0 });
}
