// Les 13: tijdelijke Route Handler die embeddings berekent voor vacatures die al waren opgeslagen. Open /api/embeddings-vullen in de browser.
import { embedMany } from 'ai';
import { connection } from 'next/server';
import { createSupabaseServerClient } from '@/lib/supabase/server';
import { EMBEDDING_MODEL, embeddingTekst } from '@/lib/vacature/embedding';

export async function GET() {
    // Altijd bij een request uitvoeren, nooit vooraf tijdens de build
    await connection();

    // Alleen lokaal te gebruiken, niet in productie
    if (process.env.NODE_ENV !== 'development') {
        return new Response('Niet beschikbaar', { status: 404 });
    }

    const supabase = createSupabaseServerClient();
    const { data, error } = await supabase
        .from('vacatures')
        .select('id, functietitel, niveau, vaardigheden')
        .is('embedding', null);

    if (error) {
        console.error('Fout bij ophalen van vacatures:', error);
        return Response.json({ error: 'Ophalen mislukt.' }, { status: 500 });
    }
    if (data.length === 0) {
        return Response.json({ bijgewerkt: 0, melding: 'Alle vacatures hebben al een embedding.' });
    }

    // embedMany maakt alle embeddings in één keer, in plaats van één aanroep per vacature
    const { embeddings } = await embedMany({
        model: EMBEDDING_MODEL,
        values: data.map((vacature) =>
            embeddingTekst({
                functietitel: vacature.functietitel,
                niveau: vacature.niveau as 'junior' | 'medior' | 'senior' | 'onbekend',
                vaardigheden: vacature.vaardigheden,
            }),
        ),
    });

    for (const [index, vacature] of data.entries()) {
        const { error: updateError } = await supabase
            .from('vacatures')
            .update({ embedding: JSON.stringify(embeddings[index]) })
            .eq('id', vacature.id);
        if (updateError) {
            console.error('Fout bij bijwerken van vacature:', updateError);
            return Response.json({ error: 'Bijwerken mislukt.' }, { status: 500 });
        }
    }

    return Response.json({ bijgewerkt: data.length });
}
