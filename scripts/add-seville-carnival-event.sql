do $add_event$
begin
  if not exists (
    select 1
    from public.events
    where title = 'Carnaval Iberoamericano — Sevilla'
      and category = 'pasacalles'
      and (starts_at at time zone 'Europe/Madrid')::date = date '2027-03-06'
  ) then
    insert into public.events (
      title, description, location, starts_at, ends_at, category, all_day, day_period
    ) values (
      'Carnaval Iberoamericano — Sevilla',
      null,
      'Sevilla',
      timestamp '2027-03-06 00:00:00' at time zone 'Europe/Madrid',
      timestamp '2027-03-07 00:00:00' at time zone 'Europe/Madrid',
      'pasacalles',
      true,
      null
    );
  end if;
end
$add_event$;
