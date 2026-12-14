-- Open shared state for a fictional, no-login classroom demo only.
-- Visitors with the project URL and anon key can change this shared demo row.
create table if not exists public.skillswap_demo (
  id text primary key check (id = 'main'),
  state jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.skillswap_demo enable row level security;
drop policy if exists "Public can read SkillSwap demo" on public.skillswap_demo;
drop policy if exists "Public can write SkillSwap demo" on public.skillswap_demo;
create policy "Public can read SkillSwap demo"
  on public.skillswap_demo for select to anon using (true);
create policy "Public can write SkillSwap demo"
  on public.skillswap_demo for all to anon using (true) with check (true);
grant select, insert, update on public.skillswap_demo to anon;
