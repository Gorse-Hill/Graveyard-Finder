-- Pin the audit trigger function's search_path (Supabase security advisor).
alter function public.reject_audit_change() set search_path = public;
