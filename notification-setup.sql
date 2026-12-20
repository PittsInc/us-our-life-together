create table if not exists public.notification_preferences (owner uuid primary key references auth.users(id) on delete cascade, preferences jsonb not null default '{}'::jsonb);
alter table public.notification_preferences enable row level security;
grant select,insert,update on public.notification_preferences to authenticated;
grant select on public.notification_preferences to service_role;
drop policy if exists own_notification_preferences on public.notification_preferences;
create policy own_notification_preferences on public.notification_preferences for all to authenticated using (owner=auth.uid() and public.is_couple_member()) with check (owner=auth.uid() and public.is_couple_member());
