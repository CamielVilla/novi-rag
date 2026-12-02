# Stappenplan RAG: van startpunt naar eindpunt

Volg de stappen in deze volgorde. Elke stap eindigt met een controle: werkt die, ga dan door naar de volgende stap. De TODO's in de code staan in dezelfde volgorde.

Werk je in je eigen project? Volg dezelfde stappen, maar met je eigen tabel en je eigen namen, bijvoorbeeld `recept_chunks` in plaats van `vacature_chunks`.

## Stap 0. Klaarzetten (vóór de les)

Volg `STARTPROJECT.md`: `.env.local` invullen, `supabase/setup.sql` en `supabase/seed.sql` uitvoeren, `npm install` en `npm run dev`. Open daarna één keer `http://localhost:3000/api/embeddings-vullen`.

**Klaar als:** de chat werkt, en op de pagina Opgeslagen vacatures de zes voorbeeldvacatures staan, met vergelijkbare vacatures erbij.

## Stap 1. Tabel en zoekfunctie in Supabase

Schrijf in `supabase/les14.sql`:

- een tabel `vacature_chunks` met `vacature_id` (met `on delete cascade`), `positie`, `inhoud` en `embedding extensions.vector(1536)`, en RLS aan;
- een functie `match_vacature_chunks(query_embedding, match_threshold, match_count)` die per chunk de inhoud, de similarity en via een `join` de functietitel en het bedrijf teruggeeft.

Voer het bestand uit in de SQL Editor en werk de types bij:

```bash
npx supabase gen types typescript --remote=<jouw-project-id> > src/lib/supabase/database.types.ts
```

**Klaar als:** je de tabel `vacature_chunks` ziet in de Table Editor, en TypeScript geen fouten geeft.

## Stap 2. Oefening: kies je chunkgrootte

Open `/api/oefening` in de browser. Die route staat al klaar: je ziet per instelling de chunks, de beste chunk en de scores. Verander `VRAAG`, `TEKST` of `INSTELLINGEN` in `src/app/api/oefening/route.ts`, ververs de pagina en vergelijk. Kies daarna een grootte en overlap. Zet die als standaardwaarden in `maakChunks()` in `src/lib/vacature/chunks.ts`.

**Klaar als:** je kunt uitleggen waarom je grootte en overlap bij je teksten passen. Voor de voorbeeldvacatures werkt 400 tekens met 100 overlap goed.

## Stap 3. Chunks maken bij het opslaan

- `src/lib/vacature/chunks.ts`: maak `chunkEmbeddingTekst()` (de titel en het bedrijf boven de chunk) en `indexeerVacature()` (knippen, `embedMany()`, opslaan).
- `src/lib/vacature/cruds.ts`: vraag in `saveVacature()` het id op met `.select('id').single()`, en roep daarna `indexeerVacature()` aan.

**Klaar als:** na het opslaan van een nieuwe vacature via de chat er rijen in `vacature_chunks` staan.

## Stap 4. Chunks voor vacatures die er al stonden

Bouw `src/app/api/chunks-vullen/route.ts` en open `/api/chunks-vullen` in de browser.

**Klaar als:** `select count(*) from vacature_chunks;` in de SQL Editor ongeveer 30 chunks laat zien bij de voorbeelddata. Verander je later je chunkgrootte, indexeer dan alles opnieuw.

## Stap 5. Ophalen

Maak in `src/lib/vacature/cruds.ts` de functie `zoekInChunks(vraag)`: een embedding van de vraag, en `supabase.rpc('match_vacature_chunks', ...)`. Kies een drempelwaarde en een maximum aantal chunks.

**Klaar als:** een tijdelijke `console.log` bij "leaseauto" de chunks van Voltaland en Wolkenwerk laat zien. Begin met een drempel van 0.2 en maximaal 8 chunks, en pas die aan op wat je ziet.

## Stap 6. Variant 1: bij elke vraag ophalen

- `src/app/api/chat/route.ts`: maak `RAG_ALTIJD_OPHALEN` en zet die op `true`. Haal de laatste vraag op met `laatsteGebruikersTekst()`, zoek met `zoekInChunks()` en zet de fragmenten met een nummer en de vacature onder de instructions. Voeg de regels toe: alleen de fragmenten gebruiken, elk fragment apart lezen, eerlijk zijn als het er niet in staat, en de bron noemen.
- `src/lib/chat/types.ts`: maak een type `ChatMetadata` met `bronnen` en gebruik dat in `ChatMessage`.
- `route.ts`: stuur de bronnen mee met `messageMetadata` bij `part.type === 'start'`.
- `src/app/components/Chat.tsx`: toon `message.metadata?.bronnen` met `<BronnenLijst />`.

**Klaar als:** "Welke opgeslagen vacatures bieden een leaseauto?" een antwoord met Voltaland en Wolkenwerk geeft, met de bronnen eronder. En een vraag die niet in de vacatures staat, geeft "dat staat er niet in".

## Stap 7. Variant 2: RAG als tool

- `src/lib/tools/zoekInVacatureteksten.ts`: maak de tool, met een zelfstandige zoekvraag als input en een description die duidelijk maakt wanneer het model hem gebruikt, en wanneer `zoekVacatures`.
- `src/lib/tools/index.ts`: voeg de tool toe.
- `route.ts`: voeg de tool toe aan `activeTools` in `prepareStep`. Vergeet je dit, dan kan het model de tool nooit aanroepen. Zet daarna `RAG_ALTIJD_OPHALEN` op `false`.
- `src/app/components/ToolWeergave.tsx`: voeg een case toe, met `<BronnenLijst bronnen={bronnenUit(part.output)} />` bij `output-available`.

**Klaar als:** de vervolgvraag "En krijg je daar een opleidingsbudget?" na een vraag over Wolkenwerk ook werkt.

## Stap 8. Testen

Maak een testset van vijf vragen, waarvan één die niet in je data staat. Controleer per vraag eerst of de juiste chunk is opgehaald, en pas daarna het antwoord.

**Klaar als:** je per vraag weet of het ophalen en het antwoord klopten, en wat je hebt aangepast.

## Loop je vast?

- **De chatbot vindt niets.** Zet tijdelijk een `console.log` met de scores zonder drempel. Liggen de scores onder je drempel, verlaag die dan.
- **De verkeerde tool wordt gebruikt.** Maak de descriptions scherper, en begin een nieuw gesprek: oude antwoorden in de geschiedenis sturen het model ook. Een leeg gesprek krijg je met `delete from chats_ai_bot;`.
- **Je wijziging in de code lijkt niet te werken.** Herstart de dev server met Ctrl+C en `npm run dev`.
- **"Een leaseauto bieden we niet" komt bovenaan.** Dat klopt: die chunk gaat ook over een leaseauto. Het model moet elk fragment lezen, en zoekt daarom met genoeg chunks.
