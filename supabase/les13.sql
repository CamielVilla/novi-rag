-- Les 13: voer dit uit in de SQL Editor van Supabase, na supabase/vacatures.sql uit Les 11.

-- Les 13: pgvector aanzetten
create extension if not exists vector with schema extensions;

-- Les 13: kolom voor de embedding. 1536 dimensies past bij text-embedding-3-small.
alter table public.vacatures
  add column if not exists embedding extensions.vector(1536);

-- Les 13: zoeken op betekenis, met een drempelwaarde, een maximum en een optioneel filter op niveau (hybride zoeken)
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

-- Les 13: vergelijkbare vacatures, op basis van de embedding die al in de database staat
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

-- Les 13 (optioneel): index, pas nodig bij veel rijen
-- create index on public.vacatures using hnsw (embedding vector_cosine_ops);
