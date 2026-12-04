-- Flag caretaker reports whose GPS fix is far from the grave or too imprecise.
-- Reports are still stored, so no visit is lost. The admin list shows the flag for review.
-- gps_review values: null (fix is close and precise), 'far_from_grave', 'low_accuracy', 'no_fix'.
alter table public.condition_reports
  add column if not exists gps_review text
  check (gps_review is null or gps_review in ('far_from_grave', 'low_accuracy', 'no_fix'));

create or replace function public.set_report_gps_review()
returns trigger
language plpgsql
set search_path = public
as $$
declare
  v_lat double precision;
  v_lng double precision;
  v_dist_m double precision;
  c_max_distance_m constant double precision := 150;
  c_max_accuracy_m constant double precision := 100;
begin
  if new.gps_lat is null or new.gps_lng is null then
    new.gps_review := 'no_fix';
    return new;
  end if;

  select gps_lat, gps_lng into v_lat, v_lng from public.graves where id = new.grave_id;
  if v_lat is null then
    return new;
  end if;

  -- Haversine distance in metres.
  v_dist_m := 2 * 6371000 * asin(sqrt(
    power(sin(radians(new.gps_lat - v_lat) / 2), 2) +
    cos(radians(v_lat)) * cos(radians(new.gps_lat)) *
    power(sin(radians(new.gps_lng - v_lng) / 2), 2)
  ));

  if v_dist_m > c_max_distance_m then
    new.gps_review := 'far_from_grave';
  elsif new.gps_accuracy_m is not null and new.gps_accuracy_m > c_max_accuracy_m then
    new.gps_review := 'low_accuracy';
  end if;
  return new;
end;
$$;

drop trigger if exists trg_report_gps_review on public.condition_reports;
create trigger trg_report_gps_review
  before insert on public.condition_reports
  for each row execute function public.set_report_gps_review();

revoke all on function public.set_report_gps_review() from public, anon, authenticated;
