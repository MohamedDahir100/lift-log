-- Lift Log seed data: the week of Nov 30 - Dec 2, 2026.
-- 1. Create your account in the app first.
-- 2. Replace YOUR_EMAIL_HERE below with the email you signed up with.
-- 3. Run this in the Supabase SQL Editor. Safe to run twice: it clears these
--    three seeded sessions before inserting them again.
-- Blank cells in the spec (unreported reps) are stored as null.

do $$
declare
  uid uuid;
  w   uuid;
begin
  select id into uid from auth.users where email = 'YOUR_EMAIL_HERE';
  if uid is null then
    raise exception 'No account with that email. Sign up in the app first, then edit the email in seed.sql.';
  end if;

  delete from public.workouts
   where user_id = uid
     and (performed_on, day_key) in (('2026-11-30','mon'), ('2026-12-01','tue'), ('2026-12-02','wed'));

  -- Mon Nov 30: Push A
  insert into public.workouts (user_id, performed_on, day_key, notes)
  values (uid, '2026-11-30', 'mon', 'Seeded. Incline press set 3 went to failure on 2 min rest.')
  returning id into w;

  insert into public.sets (user_id, workout_id, exercise_id, exercise_name, set_number, weight, reps, feel, target_min, target_max, created_at) values
    (uid, w, 'incline_smith',  'Incline Smith bench press',         3,  90,    5, 'hard', 5,  8,  '2026-11-30 18:00-05'),
    (uid, w, 'seated_db_press','Seated DB shoulder press',          1,  50,    7, null,   6,  10, '2026-11-30 18:10-05'),
    (uid, w, 'cable_fly',      'Cable chest fly',                   1,  45, null, 'easy', 10, 15, '2026-11-30 18:20-05'),
    (uid, w, 'oh_cable_tri',   'Overhead cable triceps extension',  1,  70, null, 'easy', 10, 15, '2026-11-30 18:22-05'),
    (uid, w, 'cable_lateral',  'Cable lateral raise',               1,  20,   12, null,   12, 20, '2026-11-30 18:30-05'),
    (uid, w, 'cable_lateral',  'Cable lateral raise',               2,  20,   12, null,   12, 20, '2026-11-30 18:32-05');

  -- Tue Dec 1: Pull A
  insert into public.workouts (user_id, performed_on, day_key, notes)
  values (uid, '2026-12-01', 'tue', 'Seeded.')
  returning id into w;

  insert into public.sets (user_id, workout_id, exercise_id, exercise_name, set_number, weight, reps, target_min, target_max, created_at) values
    (uid, w, 'lat_pulldown',   'Lat pulldown',        1, 45, 10, 6, 10, '2026-12-01 18:00-05'),
    (uid, w, 'cs_row',         'Chest-supported row', 1, 45, 10, 8, 12, '2026-12-01 18:10-05'),
    (uid, w, 'incline_db_curl','Incline DB curl',     1, 20, 12, 8, 12, '2026-12-01 18:20-05'),
    (uid, w, 'hammer_curl',    'Hammer curl',         1, 20, 12, 8, 12, '2026-12-01 18:30-05');

  -- Wed Dec 2: old delts and core day (this work now lives on Mon, Tue, Thu and Sat)
  insert into public.workouts (user_id, performed_on, day_key, notes)
  values (uid, '2026-12-02', 'wed', 'Seeded. Old Wednesday delts and core session.')
  returning id into w;

  insert into public.sets (user_id, workout_id, exercise_id, exercise_name, set_number, weight, reps, target_min, target_max, created_at) values
    (uid, w, 'cable_lateral',      'Cable lateral raise', 1,   20, 12, 12, 20, '2026-12-02 18:00-05'),
    (uid, w, 'cable_crunch',       'Cable crunch',        1,  130, 12, 10, 15, '2026-12-02 18:05-05'),
    (uid, w, 'reverse_pec_deck',   'Reverse pec deck',    1,   60, 12, 12, 20, '2026-12-02 18:10-05'),
    (uid, w, 'hanging_knee_raise', 'Hanging knee raise',  1, null, 15, 10, 15, '2026-12-02 18:15-05');
end $$;
