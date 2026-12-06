-- Lift Log database schema
-- Run once in the Supabase SQL Editor (Project > SQL Editor > New query > paste > Run).
-- Safe to re-run: every statement checks whether the object already exists.

create table if not exists public.workouts (
  id           uuid primary key default gen_random_uuid(),
  user_id      uuid not null default auth.uid() references auth.users (id) on delete cascade,
  performed_on date not null,
  day_key      text not null check (day_key in ('mon','tue','wed','thu','fri','sat','sun')),
  started_at   timestamptz,
  finished_at  timestamptz,
  notes        text,
  created_at   timestamptz not null default now(),
  unique (user_id, performed_on, day_key)
);

create table if not exists public.sets (
  id            uuid primary key default gen_random_uuid(),
  user_id       uuid not null default auth.uid() references auth.users (id) on delete cascade,
  workout_id    uuid not null references public.workouts (id) on delete cascade,
  exercise_id   text not null,
  exercise_name text not null,
  set_number    int  not null,
  weight        numeric,             -- lbs; null for bodyweight moves
  reps          int,                 -- seconds for timed holds
  feel          text check (feel in ('easy','good','hard')),
  rest_seconds  int,
  target_min    int,
  target_max    int,
  created_at    timestamptz not null default now()
);

create index if not exists sets_user_exercise_idx on public.sets (user_id, exercise_id, created_at desc);
create index if not exists sets_workout_idx on public.sets (workout_id);

create table if not exists public.bodyweights (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null default auth.uid() references auth.users (id) on delete cascade,
  measured_on date not null,
  weight      numeric not null,
  created_at  timestamptz not null default now(),
  unique (user_id, measured_on)
);

-- Row-level security: each signed-in user can only see and change their own rows.
alter table public.workouts    enable row level security;
alter table public.sets        enable row level security;
alter table public.bodyweights enable row level security;

drop policy if exists "own workouts" on public.workouts;
create policy "own workouts" on public.workouts
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

drop policy if exists "own sets" on public.sets;
create policy "own sets" on public.sets
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

drop policy if exists "own bodyweights" on public.bodyweights;
create policy "own bodyweights" on public.bodyweights
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
