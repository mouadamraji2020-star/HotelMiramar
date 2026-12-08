-- Hôtel Miramar Tanger: protections for the owner (photo trash for 30 days + blocked dates per room)
-- HOW TO USE: Supabase dashboard (project hotel-miramar!) > SQL Editor > New query > paste ALL of this > Run.
-- Run setup.sql and photos.sql first. Safe to run twice.

-- 1) Photo trash: a deleted photo only gets a date; the website stops showing it, the admin can restore it
alter table public.site_photos add column if not exists deleted_at timestamptz;
drop policy if exists "photos read" on public.site_photos;
create policy "photos read" on public.site_photos for select to anon, authenticated using (deleted_at is null);
-- (the admin policy "photos admin" from photos.sql still lets the admin see and change everything)

-- 2) Blocked dates per room (no personal data; guests only learn "not available")
create table if not exists public.room_blocks (
  id        bigint generated always as identity primary key,
  room      text not null check (room in ('r1','r2','r3','r4','r5')),
  date_from date not null,
  date_to   date not null,
  created_at timestamptz not null default now(),
  check (date_to >= date_from)
);
create index if not exists room_blocks_dates_idx on public.room_blocks (date_to, date_from);

alter table public.room_blocks enable row level security;
drop policy if exists "blocks read"  on public.room_blocks;
drop policy if exists "blocks admin" on public.room_blocks;
create policy "blocks read"  on public.room_blocks for select to anon, authenticated using (true);
create policy "blocks admin" on public.room_blocks for all    to authenticated using (public.is_admin()) with check (public.is_admin());

grant select on public.room_blocks to anon;
grant select, insert, update, delete on public.room_blocks to authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;
