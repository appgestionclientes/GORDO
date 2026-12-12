-- Ranking online de "Escalar al Gordo"
-- Pégalo en Supabase → SQL Editor → New query → Run

create table if not exists public.scores (
  id uuid primary key,
  name text not null check (char_length(name) between 2 and 16),
  meters integer not null check (meters between 0 and 10000000),
  updated_at timestamptz not null default now()
);

-- Nunca deja bajar un récord: siempre se queda el más alto
create or replace function public.keep_best() returns trigger language plpgsql as $$
begin
  new.meters := greatest(old.meters, new.meters);
  new.updated_at := now();
  return new;
end $$;

drop trigger if exists scores_keep_best on public.scores;
create trigger scores_keep_best before update on public.scores
for each row execute function public.keep_best();

alter table public.scores enable row level security;

drop policy if exists "leer ranking" on public.scores;
create policy "leer ranking" on public.scores for select to anon using (true);

drop policy if exists "subir marca" on public.scores;
create policy "subir marca" on public.scores for insert to anon
  with check (char_length(name) between 2 and 16 and meters between 0 and 10000000);

drop policy if exists "mejorar marca" on public.scores;
create policy "mejorar marca" on public.scores for update to anon
  using (true)
  with check (char_length(name) between 2 and 16 and meters between 0 and 10000000);
