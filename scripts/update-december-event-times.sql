do $update_december_times$
begin
  update public.events
  set starts_at = timestamp '2026-12-19 10:00:00' at time zone 'Europe/Madrid',
      ends_at = timestamp '2026-12-19 14:00:00' at time zone 'Europe/Madrid',
      description = 'Horario aproximado: por la mañana.',
      all_day = false
  where title = 'Tarragona'
    and category = 'viajes'
    and (starts_at at time zone 'Europe/Madrid')::date = date '2026-12-19';

  update public.events
  set starts_at = timestamp '2026-12-19 18:00:00' at time zone 'Europe/Madrid',
      ends_at = timestamp '2026-12-19 23:00:00' at time zone 'Europe/Madrid',
      description = 'Horario aproximado: por la tarde y noche.',
      all_day = false
  where title = 'Valencia — Estación del Norte'
    and category = 'presentaciones'
    and (starts_at at time zone 'Europe/Madrid')::date = date '2026-12-19';
end
$update_december_times$;
