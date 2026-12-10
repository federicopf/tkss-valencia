do $update_december_times$
begin
  update public.events
  set starts_at = timestamp '2026-12-19 00:00:00' at time zone 'Europe/Madrid',
      ends_at = timestamp '2026-12-20 00:00:00' at time zone 'Europe/Madrid',
      description = null,
      all_day = true,
      day_period = 'morning'
  where title = 'Tarragona'
    and category = 'viajes'
    and (starts_at at time zone 'Europe/Madrid')::date = date '2026-12-19';

  update public.events
  set starts_at = timestamp '2026-12-19 00:00:00' at time zone 'Europe/Madrid',
      ends_at = timestamp '2026-12-20 00:00:00' at time zone 'Europe/Madrid',
      description = null,
      all_day = true,
      day_period = 'afternoon_evening'
  where title = 'Valencia — Estación del Norte'
    and category = 'presentaciones'
    and (starts_at at time zone 'Europe/Madrid')::date = date '2026-12-19';
end
$update_december_times$;
