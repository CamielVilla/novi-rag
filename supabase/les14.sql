-- RAG: schrijf hier de SQL voor deze les en voer die uit in de SQL Editor van Supabase.
-- Staan de tabel vacatures en de embeddings nog niet in je Supabase-project? Voer dan eerst supabase/vacatures.sql en supabase/les13.sql uit.

-- TODO: maak een tabel voor de chunks, bijvoorbeeld vacature_chunks, met:
--       - een id, de vacature waar de chunk bij hoort (met on delete cascade), de positie en de inhoud
--       - een kolom embedding met het juiste aantal dimensies, bijvoorbeeld extensions.vector(1536)

-- TODO: zet RLS aan op de nieuwe tabel, net als bij vacatures

-- TODO: schrijf een functie die de meest relevante chunks bij een vraag ophaalt, bijvoorbeeld match_vacature_chunks, met:
--       - de embedding van de vraag, een drempelwaarde en een maximum aantal chunks
--       - per chunk de inhoud, de similarity en de gegevens voor de bronvermelding (gebruik een join op vacatures)
