-- Sky Hop leaderboard: run once in Supabase > SQL Editor > New query > Run.
-- Safe to commit to the repo: it contains no keys or personal data.

create table if not exists public.runs (
  id            bigint generated always as identity primary key,
  created_at    timestamptz not null default now(),
  player        text    not null check (char_length(player) between 1 and 40),
  character     text    not null check (char_length(character) between 1 and 40),
  score         integer not null check (score between 0 and 10000000),
  height        integer not null check (height >= 0),
  coins         integer not null check (coins >= 0),
  height_points integer,
  coin_points   integer,
  duration_s    integer check (duration_s >= 0),
  saves_used    integer check (saves_used >= 0),
  d20_rolls     integer[] default '{}',
  version       text
);

create index if not exists runs_score_idx on public.runs (score desc);

-- Row level security: the public key can add and read runs, never edit or delete.
alter table public.runs enable row level security;

drop policy if exists "anyone can read runs" on public.runs;
create policy "anyone can read runs" on public.runs
  for select to anon, authenticated using (true);

drop policy if exists "anyone can add runs" on public.runs;
create policy "anyone can add runs" on public.runs
  for insert to anon, authenticated with check (true);

grant usage on schema public to anon, authenticated;
grant select, insert on public.runs to anon, authenticated;

-- Best score per character and per player (security_invoker keeps the table rules in force).
create or replace view public.best_by_character with (security_invoker = true) as
  select distinct on (character) player, character, score, created_at
  from public.runs order by character, score desc, created_at;

create or replace view public.best_by_player with (security_invoker = true) as
  select distinct on (player) player, character, score, created_at
  from public.runs order by player, score desc, created_at;

grant select on public.best_by_character, public.best_by_player to anon, authenticated;

-- Before Christmas, clear test scores with:  delete from public.runs;
-- (run in the SQL Editor, which uses admin rights; the game itself cannot delete)
