-- Supabase schema for Malthes dagbog
-- Run this in Supabase: SQL Editor

create table if not exists public.entries (
  date date primary key,
  sleep text,
  home_mood text,
  food text,
  comment text,
  institution_mood text,
  institution_food text,
  institution_comment text,
  entries text
);

-- Allow the publishable/anonymous key to read and insert/update rows.
-- This project intentionally uses a shared diary, so access is open to anyone
-- who knows the public site URL.
alter table public.entries enable row level security;

drop policy if exists "Public read entries" on public.entries;
create policy "Public read entries"
  on public.entries
  for select
  to anon, authenticated
  using (true);

drop policy if exists "Public insert entries" on public.entries;
create policy "Public insert entries"
  on public.entries
  for insert
  to anon, authenticated
  with check (true);

drop policy if exists "Public update entries" on public.entries;
create policy "Public update entries"
  on public.entries
  for update
  to anon, authenticated
  using (true)
  with check (true);

-- Reload PostgREST's table schema cache after creating/updating tables.
notify pgrst, 'reload schema';
