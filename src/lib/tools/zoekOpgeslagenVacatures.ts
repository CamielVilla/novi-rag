// Les 13: tool die op betekenis zoekt in de opgeslagen vacatures. Alleen lezen, dus geen goedkeuring nodig.
import { tool } from 'ai';
import { z } from 'zod';
import { zoekOpBetekenis } from '@/lib/vacature/cruds';

export const zoekOpgeslagenVacatures = tool({
    description:
        // RAG: description aangescherpt. Deze tool zoekt alleen in titel, niveau en vaardigheden, dus niet bij vragen over de inhoud van de tekst
        'Zoek opgeslagen vacatures op functie, vaardigheden of niveau. Deze tool kent alleen de titel, het niveau en de vaardigheden. ' +
        'Niet gebruiken voor vragen over de inhoud van een vacature, zoals arbeidsvoorwaarden, salaris, thuiswerken, taken of eisen: daarvoor is zoekInVacatureteksten. ' +
        'Niet gebruiken voor nieuwe, openstaande vacatures: daarvoor is zoekVacatures.',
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
