-- The dates came without years; birthdays begin in 2026 so this year's
-- already-passed dates remain visible in the historical calendar.
do $import_calendar$
begin

insert into public.event_series (title, category, frequency, starts_on, all_day)
select v.title, v.category, v.frequency, v.starts_on::date, v.all_day
from (values
  ('Cumpleaños — Kevin (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-01-08', true),
  ('Cumpleaños — Aurora (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-01-12', true),
  ('Cumpleaños — Rodrigo (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-01-19', true),
  ('Cumpleaños — Yesenia (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-02-14', true),
  ('Cumpleaños — Federico (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-03-20', true),
  ('Cumpleaños — Adaly (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-03-23', true),
  ('Cumpleaños — Jhoel (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-04-06', true),
  ('Cumpleaños — Alejandro (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-05-01', true),
  ('Cumpleaños — Damaris (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-05-06', true),
  ('Cumpleaños — Estefany (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-05-15', true),
  ('Cumpleaños — Marco S (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-06-13', true),
  ('Cumpleaños — Greyci (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-06-13', true),
  ('Cumpleaños — Gardenia (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-06-16', true),
  ('Cumpleaños — Mayber (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-06-26', true),
  ('Cumpleaños — Arantxa (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-06-30', true),
  ('Cumpleaños — Ruliet (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-08-11', true),
  ('Cumpleaños — Fresia (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-08-15', true),
  ('Cumpleaños — Lupita (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-08-30', true),
  ('Cumpleaños — Ana (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-10-04', true),
  ('Cumpleaños — Belén (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-10-09', true),
  ('Cumpleaños — Julia (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-11-02', true),
  ('Cumpleaños — Dolores (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-11-02', true),
  ('Cumpleaños — Martha (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-11-11', true),
  ('Cumpleaños — Norka (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-11-11', true),
  ('Cumpleaños — Marisel (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-11-14', true),
  ('Cumpleaños — Alexia (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-12-09', true),
  ('Cumpleaños — Magui (Bloque Mixto)', 'cumpleanos', 'yearly', '2026-12-21', true),

  ('Cumpleaños — Herlan (Julas y Mamalas)', 'cumpleanos', 'yearly', '2026-01-29', true),
  ('Cumpleaños — Shirley (Julas y Mamalas)', 'cumpleanos', 'yearly', '2026-03-08', true),
  ('Cumpleaños — Patty (Julas y Mamalas)', 'cumpleanos', 'yearly', '2026-06-08', true),
  ('Cumpleaños — Maydelin (Julas y Mamalas)', 'cumpleanos', 'yearly', '2026-06-12', true),
  ('Cumpleaños — Carmen (Julas y Mamalas)', 'cumpleanos', 'yearly', '2026-07-14', true),
  ('Cumpleaños — Layla (Julas y Mamalas)', 'cumpleanos', 'yearly', '2026-08-12', true),
  ('Cumpleaños — Mijhael (Julas y Mamalas)', 'cumpleanos', 'yearly', '2026-10-13', true),
  ('Cumpleaños — Eddy (Julas y Mamalas)', 'cumpleanos', 'yearly', '2026-10-16', true),
  ('Cumpleaños — Gelen (Julas y Mamalas)', 'cumpleanos', 'yearly', '2026-10-24', true),
  ('Cumpleaños — Luis (Julas y Mamalas)', 'cumpleanos', 'yearly', '2026-11-09', true),
  ('Cumpleaños — Yinyer (Julas y Mamalas)', 'cumpleanos', 'yearly', '2026-11-14', true),
  ('Cumpleaños — Samanta (Julas y Mamalas)', 'cumpleanos', 'yearly', '2026-12-03', true),
  ('Cumpleaños — María (Julas y Mamalas)', 'cumpleanos', 'yearly', '2026-12-05', true),
  ('Cumpleaños — Fran (Julas y Mamalas)', 'cumpleanos', 'yearly', '2026-12-08', true),

  ('Cumpleaños — Angie (Miskis)', 'cumpleanos', 'yearly', '2026-03-23', true),
  ('Cumpleaños — Mabi (Miskis)', 'cumpleanos', 'yearly', '2026-05-19', true),
  ('Cumpleaños — Lucia (Miskis)', 'cumpleanos', 'yearly', '2026-08-12', true),
  ('Cumpleaños — Ainhoa (Miskis)', 'cumpleanos', 'yearly', '2026-09-07', true),
  ('Cumpleaños — Natalia (Miskis)', 'cumpleanos', 'yearly', '2026-09-19', true),
  ('Cumpleaños — Galia (Miskis)', 'cumpleanos', 'yearly', '2026-10-15', true),
  ('Cumpleaños — Katy (Miskis)', 'cumpleanos', 'yearly', '2026-12-03', true),
  ('Cumpleaños — Maitane (Miskis)', 'cumpleanos', 'yearly', '2026-12-12', true),

  ('Cumpleaños — Asier (Chaskas)', 'cumpleanos', 'yearly', '2026-02-03', true),
  ('Cumpleaños — Elvis (Elvisiño) (Chaskas)', 'cumpleanos', 'yearly', '2026-04-12', true),
  ('Cumpleaños — Brandito (Chaskas)', 'cumpleanos', 'yearly', '2026-05-16', true),
  ('Cumpleaños — Alister (Chaskas)', 'cumpleanos', 'yearly', '2026-07-10', true),
  ('Cumpleaños — Brian (Chaskas)', 'cumpleanos', 'yearly', '2026-11-07', true),
  ('Cumpleaños — Álvaro (Chaskas)', 'cumpleanos', 'yearly', '2026-11-22', true),
  ('Cumpleaños — Agusto (Chaskas)', 'cumpleanos', 'yearly', '2026-12-06', true),
  ('Cumpleaños — Guty (Chaskas)', 'cumpleanos', 'yearly', '2026-12-09', true),

  ('Cumpleaños — Eli (Kalinchas)', 'cumpleanos', 'yearly', '2026-05-05', true),
  ('Cumpleaños — Celia (Kalinchas)', 'cumpleanos', 'yearly', '2026-05-19', true),

  ('Cumpleaños — Marco (Rompes)', 'cumpleanos', 'yearly', '2026-04-03', true),
  ('Cumpleaños — Wil (Rompes)', 'cumpleanos', 'yearly', '2026-04-13', true),
  ('Cumpleaños — Ronald (Rompes)', 'cumpleanos', 'yearly', '2026-05-21', true),
  ('Cumpleaños — Alex (Rompes)', 'cumpleanos', 'yearly', '2026-10-24', true),

  ('Cumpleaños — Alexa (Killas)', 'cumpleanos', 'yearly', '2026-03-20', true),
  ('Cumpleaños — Sara (Killas)', 'cumpleanos', 'yearly', '2026-05-02', true),
  ('Cumpleaños — Ainara (Killas)', 'cumpleanos', 'yearly', '2026-06-06', true),
  ('Cumpleaños — Karen (Killas)', 'cumpleanos', 'yearly', '2026-09-01', true),
  ('Cumpleaños — Angeline (Killas)', 'cumpleanos', 'yearly', '2026-09-17', true),
  ('Cumpleaños — Sthefi (Killas)', 'cumpleanos', 'yearly', '2026-10-10', true),
  ('Cumpleaños — Adriana (Killas)', 'cumpleanos', 'yearly', '2026-11-25', true),
  ('Cumpleaños — Lili (Killas)', 'cumpleanos', 'yearly', '2026-12-03', true),

  ('Cumpleaños — Gustavo (Machus)', 'cumpleanos', 'yearly', '2026-04-11', true),
  ('Cumpleaños — Maycol (Machus)', 'cumpleanos', 'yearly', '2026-06-13', true),
  ('Cumpleaños — Danni (Machus)', 'cumpleanos', 'yearly', '2026-08-22', true),
  ('Cumpleaños — Charlie (Machus)', 'cumpleanos', 'yearly', '2026-09-23', true)
) as v(title, category, frequency, starts_on, all_day)
where not exists (
  select 1
  from public.event_series existing
  where existing.title = v.title
    and existing.frequency = v.frequency
    and existing.starts_on = v.starts_on::date
);

-- Upcoming events use the current season (December 2026 through March 2027).
-- Approximate periods from the message are retained as descriptions, not exact times.
insert into public.events (title, description, starts_at, ends_at, category, all_day, day_period)
select v.title, v.description, v.starts_at, v.ends_at, v.category, v.all_day, v.day_period
from (values
  ('Rosafira — Russafa', null, timestamp '2026-12-12 00:00:00' at time zone 'Europe/Madrid', timestamp '2026-12-13 00:00:00' at time zone 'Europe/Madrid', 'presentaciones', true, null),
  ('Hispanos — Massanassa', null, timestamp '2026-12-13 00:00:00' at time zone 'Europe/Madrid', timestamp '2026-12-14 00:00:00' at time zone 'Europe/Madrid', 'presentaciones', true, null),
  ('Tarragona', null, timestamp '2026-12-19 00:00:00' at time zone 'Europe/Madrid', timestamp '2026-12-20 00:00:00' at time zone 'Europe/Madrid', 'viajes', true, 'morning'),
  ('Valencia — Estación del Norte', null, timestamp '2026-12-19 00:00:00' at time zone 'Europe/Madrid', timestamp '2026-12-20 00:00:00' at time zone 'Europe/Madrid', 'presentaciones', true, 'afternoon_evening'),
  ('Elección de Ñustas y kermés', 'Cada rol cocinará un plato de comida.', timestamp '2027-01-23 00:00:00' at time zone 'Europe/Madrid', timestamp '2027-01-24 00:00:00' at time zone 'Europe/Madrid', 'novenas', true, null),
  ('Carnaval de Russafa — Valencia', null, timestamp '2027-02-20 00:00:00' at time zone 'Europe/Madrid', timestamp '2027-02-21 00:00:00' at time zone 'Europe/Madrid', 'pasacalles', true, null),
  ('Londres', null, timestamp '2027-03-14 00:00:00' at time zone 'Europe/Madrid', timestamp '2027-03-15 00:00:00' at time zone 'Europe/Madrid', 'viajes', true, null)
) as v(title, description, starts_at, ends_at, category, all_day, day_period)
where not exists (
  select 1
  from public.events existing
  where existing.title = v.title
    and existing.starts_at = v.starts_at
    and existing.category = v.category
);

-- The Urkupiña novenas coincide with the already-imported fraternity dates.
update public.events
set description = coalesce(description, 'Novena de Urkupiña')
where category = 'novenas'
  and starts_at = timestamp '2027-01-08 00:00:00' at time zone 'Europe/Madrid';

update public.events
set title = 'Novena Urkupiña — Fraternidad por confirmar',
    description = 'Fraternidad pendiente de confirmar.'
where category = 'novenas'
  and starts_at = timestamp '2027-02-05 00:00:00' at time zone 'Europe/Madrid';

update public.events
set description = coalesce(description, 'Novena de Urkupiña')
where category = 'novenas'
  and starts_at = timestamp '2027-03-05 00:00:00' at time zone 'Europe/Madrid';

end
$import_calendar$;
