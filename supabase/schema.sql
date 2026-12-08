-- Food Safety check-in · Supabase schema (project: bonchon-manager-game)
-- Attendee data is NOT stored in this repo; it lives only in Supabase.
-- Tables: fs_attendees (RLS on, no policies → no direct access), fs_admin (salted SHA-256 password)
-- Public RPCs (security definer): fs_find(q), fs_checkin(id), fs_walkin(emp, name, branch)
-- Admin RPC: fs_admin_list(user, pass) → returns all rows only with the correct password
-- Realtime: trigger fs_attendees_notify → realtime.send('changed' on public topic 'fs-checkin'),
--           payload has no personal data; admin page refetches through fs_admin_list.

-- Change the admin password:
-- update public.fs_admin set username = 'elle', salt = encode(extensions.gen_random_bytes(8),'hex') where id = 1;
-- update public.fs_admin set hash = encode(sha256(convert_to(salt || 'NEW_PASSWORD','UTF8')),'hex') where id = 1;

-- Reset all check-ins (e.g. before a new round):
-- update public.fs_attendees set checked_in_at = null where course = 'FS-2026-12-08';
