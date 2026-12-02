-- RAG: voer dit uit in de SQL Editor van Supabase, na supabase/vacatures.sql en supabase/les13.sql.

-- RAG: tabel voor de stukken tekst (chunks) van elke vacature, elk met een eigen embedding.
-- Met on delete cascade verdwijnen de chunks vanzelf als de vacature wordt verwijderd.
create table if not exists public.vacature_chunks (
                                                      id uuid primary key default gen_random_uuid(),
    vacature_id uuid not null references public.vacatures(id) on delete cascade,
    positie int not null,
    inhoud text not null,
    embedding extensions.vector(1536) not null,
    created_at timestamptz not null default now()
    );

-- RAG: RLS aan zonder policies, net als bij vacatures: alleen de server met de secret key kan lezen en schrijven.
alter table public.vacature_chunks enable row level security;

-- RAG: de meest relevante chunks bij een vraag, met de vacature erbij voor de bronvermelding
create or replace function public.match_vacature_chunks (
  query_embedding extensions.vector(1536),
  match_threshold float,
  match_count int
)
returns table (vacature_id uuid, functietitel text, bedrijf text, inhoud text, similarity float)
language sql stable
as $$
select c.vacature_id, v.functietitel, v.bedrijf, c.inhoud,
       1 - (c.embedding <=> query_embedding) as similarity
from public.vacature_chunks c
         join public.vacatures v on v.id = c.vacature_id
where 1 - (c.embedding <=> query_embedding) > match_threshold
order by c.embedding <=> query_embedding
  limit match_count;
$$;
