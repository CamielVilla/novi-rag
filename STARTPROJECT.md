# Werken met het startproject van de docent

Je kunt bij elke les kiezen: je bouwt verder op je eigen project, of je gebruikt dit startproject. Gebruik je het startproject, dan heb je wel een Supabase-database nodig met dezelfde tabellen en functies als die van de docent. Je eigen Supabase-project loopt namelijk niet vanzelf gelijk met dat van de docent: elk project heeft een eigen database. Met de stappen hieronder zet je die in een paar minuten klaar.

## Eenmalig klaarzetten

1. Kopieer `.env.example` naar `.env.local` en vul in:
   - `OPENAI_API_KEY`: de key die je van de docent hebt gekregen
   - `NEXT_PUBLIC_SUPABASE_URL` en `SUPABASE_SECRET_KEY`: van je eigen Supabase-project
   - `ADZUNA_APP_ID` en `ADZUNA_APP_KEY`: maak een gratis account aan op https://developer.adzuna.com
2. Open in Supabase de SQL Editor en voer `supabase/setup.sql` uit. Dit maakt alles aan wat dit startproject nodig heeft. Het script is veilig om opnieuw te draaien: wat al bestaat, wordt overgeslagen.
3. Wil je meteen data om mee te testen? Voer dan ook `supabase/seed.sql` uit. Dat zijn zes verzonnen vacatures met hun volledige tekst en verschillende arbeidsvoorwaarden.
4. Voer `npm install` uit en start de applicatie met `npm run dev`.

## Tijdens deze les

- `setup.sql` bevat ook alles uit de les over embeddings & vector search: pgvector, de kolom `embedding` en de functies `match_vacatures` en `vergelijkbare_vacatures`.
- Heb je de voorbeeldvacatures uit `seed.sql` toegevoegd? Open dan één keer `http://localhost:3000/api/embeddings-vullen`, zodat ze een embedding krijgen. Die route werkt al.
- De SQL voor deze les schrijf je zelf in `supabase/les14.sql`: de tabel voor de chunks en de functie om ze op te halen. Voer die daarna uit in de SQL Editor, en werk de types bij.
- Zodra je `/api/chunks-vullen` hebt gebouwd, open je die één keer in de browser, zodat ook de voorbeeldvacatures chunks krijgen. Verander je daarna de chunkgrootte, dan moeten alle chunks opnieuw.
- Het hele traject van startpunt naar eindpunt staat stap voor stap in `STAPPENPLAN.md`.

## De types van Supabase

`src/lib/supabase/database.types.ts` past bij `supabase/setup.sql`. Voeg je zelf tabellen, kolommen of functies toe, werk de types dan bij:

```bash
npx supabase gen types typescript --remote=<jouw-project-id> > src/lib/supabase/database.types.ts
```

Je project-id vind je in het Supabase-dashboard onder Project Settings. Ben je nog niet ingelogd bij de Supabase CLI, voer dan eerst `npx supabase login` uit.

## Werkt het niet?

- **Een tabel bestaat al, maar met andere kolommen?** Dan heb je die eerder zelf anders aangemaakt. `setup.sql` slaat een bestaande tabel over en past hem niet aan. Vergelijk je tabel met `setup.sql`, of maak een nieuw, leeg Supabase-project aan en voer `setup.sql` daar uit.
- **Foutmelding over een ontbrekende tabel of functie?** Controleer of je `setup.sql` hebt uitgevoerd in hetzelfde Supabase-project als in je `.env.local`.
