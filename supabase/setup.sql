-- Supabase klaarzetten voor het startproject van de docent.
-- Je eigen Supabase-project loopt niet vanzelf gelijk met dat van de docent: elk project heeft een eigen database.
-- Dit script maakt in één keer alles aan wat het startproject van de les over RAG nodig heeft.
-- Voer het uit in de SQL Editor van Supabase. Het is veilig om opnieuw te draaien: wat al bestaat, wordt overgeslagen.
-- Wil je ook voorbeelddata? Voer daarna supabase/seed.sql uit.

-- Chatgeschiedenis (uit de les over prompt engineering & context)
-- RLS staat aan zonder policies: alleen de server met de secret key kan lezen en schrijven.
create table if not exists public.chats_ai_bot (
  id text primary key,
  messages jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.chats_ai_bot enable row level security;

-- Vacatures (uit de les over structured output)
create table if not exists public.vacatures (
  id uuid primary key default gen_random_uuid(),
  functietitel text not null,
  bedrijf text,
  niveau text not null check (niveau in ('junior', 'medior', 'senior', 'onbekend')),
  salaris_min integer,
  salaris_max integer,
  vaardigheden text[] not null default '{}',
  remote boolean not null,
  tekst text not null,
  created_at timestamptz not null default now()
);

alter table public.vacatures enable row level security;

-- Embeddings en zoeken op betekenis (uit de les over embeddings & vector search)
create extension if not exists vector with schema extensions;
-- Stond pgvector al in het schema public, bijvoorbeeld na create extension vector; zonder schema? Dan zet deze regel hem
-- in het schema extensions, zodat extensions.vector hieronder bestaat. Staat hij er al, dan verandert er niets.
alter extension vector set schema extensions;

alter table public.vacatures
  add column if not exists embedding extensions.vector(1536);

create or replace function public.match_vacatures (
  query_embedding extensions.vector(1536),
  match_threshold float,
  match_count int,
  filter_niveau text default null
)
returns table (id uuid, functietitel text, bedrijf text, niveau text, similarity float)
language sql stable
as $$
  select v.id, v.functietitel, v.bedrijf, v.niveau,
         1 - (v.embedding <=> query_embedding) as similarity
  from public.vacatures v
  where v.embedding is not null
    and 1 - (v.embedding <=> query_embedding) > match_threshold
    and (filter_niveau is null or v.niveau = filter_niveau)
  order by v.embedding <=> query_embedding
  limit match_count;
$$;

create or replace function public.vergelijkbare_vacatures (
  vacature_id uuid,
  match_count int default 3
)
returns table (id uuid, functietitel text, bedrijf text, niveau text, similarity float)
language sql stable
as $$
  select v.id, v.functietitel, v.bedrijf, v.niveau,
         1 - (v.embedding <=> bron.embedding) as similarity
  from public.vacatures v,
       (select embedding from public.vacatures where id = vacature_id) as bron
  where v.id <> vacature_id
    and v.embedding is not null
    and bron.embedding is not null
  order by v.embedding <=> bron.embedding
  limit match_count;
$$;

-- De tabel voor de chunks en de SQL-functie om ze op te halen bouw je zelf in deze les: zie supabase/les14.sql.
