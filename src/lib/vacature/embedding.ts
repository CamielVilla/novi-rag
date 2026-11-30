// Les 13: alles rond embeddings op één plek: welk model, welke tekst je embedt, en het maken van de embedding
import { openai } from '@ai-sdk/openai';
import { embed } from 'ai';
import type { Vacature } from '@/lib/vacature/schema';

// Het model waarmee we embeddings genereren
export const EMBEDDING_MODEL = openai.embeddingModel('text-embedding-3-small');

// Bepaal welke informatie uit de vacature we willen embedden
// RAG: Pick, zodat /api/embeddings-vullen ook rijen uit de database kan meegeven met alleen deze drie velden
export function embeddingTekst(vacature: Pick<Vacature, 'functietitel' | 'niveau' | 'vaardigheden'>) {
    return `${vacature.functietitel}
Niveau: ${vacature.niveau}
Vaardigheden: ${vacature.vaardigheden.join(', ')}`;
}

// Zet een tekst om in een embedding (een array van getallen)
export async function maakEmbedding(tekst: string) {
    const { embedding } = await embed({
        model: EMBEDDING_MODEL,
        value: tekst,
    });

    return embedding;
}
