-- Completion times for the platformer prototype (Supabase / Postgres).
-- Run this once in the SQL Editor of a new Supabase project.
--
-- Security model:
-- - Anyone can read the leaderboard.
-- - Anyone can append a new completion time.
-- - There are no update or delete policies, so anonymous players cannot
--   change or remove existing entries. Only the project owner can do that
--   from the Supabase dashboard.
-- - Usernames are not accounts. Without authentication, anyone can submit
--   a time under any username, so treat this as a friendly prototype
--   leaderboard rather than a trusted ranking.

create table if not exists public.completion_times (
  id bigint generated always as identity primary key,
  username text not null
    check (char_length(btrim(username)) between 1 and 24),
  level smallint not null default 1
    check (level between 1 and 2),
  completion_time_ms integer not null
    check (completion_time_ms between 1000 and 3600000),
  coins_collected integer not null default 0
    check (coins_collected between 0 and 10000),
  created_at timestamptz not null default now()
);

create index if not exists completion_times_level_time_idx
  on public.completion_times (level, completion_time_ms asc, created_at asc);

alter table public.completion_times enable row level security;

revoke all on table public.completion_times from anon, authenticated;
grant select, insert on table public.completion_times to anon, authenticated;

drop policy if exists "completion times are public to read"
  on public.completion_times;
create policy "completion times are public to read"
  on public.completion_times
  for select
  to anon, authenticated
  using (true);

drop policy if exists "anyone can submit a completion time"
  on public.completion_times;
create policy "anyone can submit a completion time"
  on public.completion_times
  for insert
  to anon, authenticated
  with check (true);
