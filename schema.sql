-- Run this entire script in Supabase SQL Editor.
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default 'Cư dân' check (char_length(display_name) between 1 and 18),
  coins integer not null default 100 check (coins >= 0),
  level integer not null default 1 check (level >= 1),
  xp integer not null default 0 check (xp >= 0),
  hearts integer not null default 0 check (hearts >= 0),
  job text not null default 'Chưa chọn',
  inventory jsonb not null default '[]'::jsonb,
  business boolean not null default false,
  event_claimed boolean not null default false,
  starter_done jsonb not null default '[]'::jsonb,
  daily_done jsonb not null default '[]'::jsonb,
  daily_date date not null default current_date,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
drop policy if exists "Profiles are readable by authenticated users" on public.profiles;
create policy "Profiles are readable by authenticated users" on public.profiles for select to authenticated using (true);
drop policy if exists "Users can insert their own profile" on public.profiles;
create policy "Users can insert their own profile" on public.profiles for insert to authenticated with check (auth.uid() = id);
drop policy if exists "Users can update their own profile" on public.profiles;
create policy "Users can update their own profile" on public.profiles for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);

-- NOTE: this starter schema is suitable for a prototype. For production economy,
-- never let clients directly award themselves currency. Move rewards/purchases to
-- validated Postgres RPC functions or Edge Functions before public launch.

-- Safe migration for projects upgrading from LoveTown 2.0.
alter table public.profiles add column if not exists event_claimed boolean not null default false;
