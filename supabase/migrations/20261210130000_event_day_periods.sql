alter table public.events
  add column day_period text,
  add constraint events_day_period_valid
    check (day_period is null or (all_day and day_period in ('morning', 'afternoon', 'evening', 'afternoon_evening')));

alter table public.event_series
  add column day_period text,
  add constraint event_series_day_period_valid
    check (day_period is null or (all_day and day_period in ('morning', 'afternoon', 'evening', 'afternoon_evening')));
