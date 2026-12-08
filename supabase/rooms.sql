-- Hôtel Miramar Tanger: rooms managed from the admin page (add / rename / describe / delete rooms)
-- HOW TO USE: Supabase dashboard (project hotel-miramar!) > SQL Editor > New query > paste ALL of this > Run.
-- Run setup.sql, photos.sql and protect.sql first. Safe to run twice.

create table if not exists public.site_rooms (
  id         bigint generated always as identity primary key,
  key        text not null unique check (key ~ '^r[0-9]{1,3}$'),
  name_en    text not null check (char_length(name_en) between 1 and 80),
  name_fr    text not null default '' check (char_length(name_fr) <= 80),
  name_es    text not null default '' check (char_length(name_es) <= 80),
  name_ar    text not null default '' check (char_length(name_ar) <= 80),
  desc_en    text not null default '' check (char_length(desc_en) <= 400),
  desc_fr    text not null default '' check (char_length(desc_fr) <= 400),
  desc_es    text not null default '' check (char_length(desc_es) <= 400),
  desc_ar    text not null default '' check (char_length(desc_ar) <= 400),
  beds_en    text not null default '' check (char_length(beds_en) <= 80),
  beds_fr    text not null default '' check (char_length(beds_fr) <= 80),
  beds_es    text not null default '' check (char_length(beds_es) <= 80),
  beds_ar    text not null default '' check (char_length(beds_ar) <= 80),
  capacity   int  not null default 2 check (capacity between 1 and 8),
  view       text not null default 'none' check (view in ('sea','city','none')),
  sort       int  not null default 0,
  created_at timestamptz not null default now()
);

alter table public.site_rooms enable row level security;
drop policy if exists "rooms read"  on public.site_rooms;
drop policy if exists "rooms admin" on public.site_rooms;
create policy "rooms read"  on public.site_rooms for select to anon, authenticated using (true);
create policy "rooms admin" on public.site_rooms for all    to authenticated using (public.is_admin()) with check (public.is_admin());
grant select on public.site_rooms to anon;
grant select, insert, update, delete on public.site_rooms to authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;

-- New rooms (r6, r7, ...) need their own photo section and blocked dates: relax the old "only r1..r5" rules
do $$
declare c record;
begin
  for c in select conname from pg_constraint
           where conrelid = 'public.site_photos'::regclass and contype = 'c' and pg_get_constraintdef(oid) like '%section%' loop
    execute format('alter table public.site_photos drop constraint %I', c.conname);
  end loop;
  for c in select conname from pg_constraint
           where conrelid = 'public.room_blocks'::regclass and contype = 'c' and pg_get_constraintdef(oid) like '%room%' and pg_get_constraintdef(oid) not like '%date_to%' loop
    execute format('alter table public.room_blocks drop constraint %I', c.conname);
  end loop;
end $$;
alter table public.site_photos add constraint site_photos_section_check check (section ~ '^(gallery|dining|r[0-9]{1,3})$');
alter table public.room_blocks add constraint room_blocks_room_check    check (room ~ '^r[0-9]{1,3}$');
