// Les 12: alle tools in één object. De route geeft dit object aan streamText(), en de client leidt er de types van af.
import { analyseerVacature } from '@/lib/tools/analyseerVacature';
import { zoekVacatures } from '@/lib/tools/zoekVacatures';
// Les 13: opslaan met goedkeuring
import { slaVacatureOp } from '@/lib/tools/slaVacatureOp';
// RAG: zoekOpgeslagenVacatures is weg. Die zocht alleen in titel, niveau en vaardigheden, en het model koos hem
// ook bij vragen over de inhoud van vacatures. Zoeken in opgeslagen vacatures gaat nu via de RAG-tool.
// TODO (RAG): importeer zoekInVacatureteksten en voeg die hieronder toe

export const tools = {
    zoekVacatures,
    analyseerVacature,
    slaVacatureOp,
};
