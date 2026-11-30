// Les 13: tool die op betekenis zoekt in de opgeslagen vacatures. Alleen lezen, dus geen goedkeuring nodig.
import { tool } from 'ai';
import { z } from 'zod';
import { zoekOpBetekenis } from '@/lib/vacature/cruds';

export const zoekOpgeslagenVacatures = tool({
    description:
        'Zoek op betekenis in de vacatures die de gebruiker eerder heeft opgeslagen in zijn eigen database. Niet gebruiken voor nieuwe, openstaande vacatures: daarvoor is zoekVacatures.',
    inputSchema: z.object({
        zoekvraag: z.string().describe('Waar de gebruiker naar zoekt, in eigen woorden, bijvoorbeeld "frontend met React"'),
        niveau: z
            .enum(['junior', 'medior', 'senior', 'onbekend'])
            .nullable()
            .describe('Niveau om op te filteren, of null als de gebruiker geen niveau noemt'),
    }),
    execute: async ({ zoekvraag, niveau }) => {
        try {
            return await zoekOpBetekenis(zoekvraag, niveau);
        } catch (error) {
            console.error('Fout bij zoeken in opgeslagen vacatures:', error);
            throw new Error('Zoeken in de opgeslagen vacatures is mislukt.');
        }
    },
});
