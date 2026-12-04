-- Reports far from the grave, with a poor fix or without a fix are flagged for review.
begin;
insert into public.graves (id, qr_token, name, gps_lat, gps_lng)
values ('00000000-0000-0000-0000-0000000000a1', 'GPSREVIEWTESTTOKEN00000A', 'GPS test', 9.5459, 44.0574);

insert into public.devices (device_id, token_hash) values ('00000000-0000-0000-0000-0000000000d1', 'x')
on conflict do nothing;

insert into public.condition_reports (id, client_report_id, grave_id, device_id, condition, gps_lat, gps_lng, gps_accuracy_m, visit_date)
values
 ('00000000-0000-0000-0000-0000000000b1','00000000-0000-0000-0000-0000000000b1','00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000d1','good',9.5460,44.0575,10,now()),
 ('00000000-0000-0000-0000-0000000000b2','00000000-0000-0000-0000-0000000000b2','00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000d1','good',9.6000,44.2000,10,now()),
 ('00000000-0000-0000-0000-0000000000b3','00000000-0000-0000-0000-0000000000b3','00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000d1','good',9.5460,44.0575,500,now()),
 ('00000000-0000-0000-0000-0000000000b4','00000000-0000-0000-0000-0000000000b4','00000000-0000-0000-0000-0000000000a1','00000000-0000-0000-0000-0000000000d1','good',null,null,null,now());

do $$
begin
  assert (select gps_review from public.condition_reports where id = '00000000-0000-0000-0000-0000000000b1') is null, 'close report not flagged';
  assert (select gps_review from public.condition_reports where id = '00000000-0000-0000-0000-0000000000b2') = 'far_from_grave', 'far report flagged';
  assert (select gps_review from public.condition_reports where id = '00000000-0000-0000-0000-0000000000b3') = 'low_accuracy', 'low accuracy flagged';
  assert (select gps_review from public.condition_reports where id = '00000000-0000-0000-0000-0000000000b4') = 'no_fix', 'no fix flagged';
end $$;
rollback;
