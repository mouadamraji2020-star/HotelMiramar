-- Hôtel Miramar Tanger: who may use the admin page (instead of one e-mail written inside a function)
-- HOW TO USE: Supabase dashboard (project hotel-miramar!) > SQL Editor > New query > paste ALL of this > Run.
-- Run after setup.sql. Safe to run twice.
-- BEFORE RUNNING: the e-mail on the INSERT line below must be the one you sign in with today.

create table if not exists public.site_admins (
  email    text primary key check (email = lower(email)),
  added_at timestamptz not null default now()
);
alter table public.site_admins enable row level security;     -- no policies: nobody can read or edit this list through the website or the API
revoke all on public.site_admins from anon, authenticated;

-- the admin check now reads that list (security definer = it may read the list although nobody else can)
create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.site_admins where email = lower(auth.jwt() ->> 'email'))
$$;

insert into public.site_admins (email) values ('moadamraji2023@gmail.com') on conflict do nothing;   -- <<< your sign-in e-mail

-- ========= HANDING OVER TO THE OWNER (do this later, in this order) =========
-- 1) Authentication > Users > Add user > Create new user: the OWNER'S e-mail + a temporary password, tick "Auto Confirm User".
-- 2) Run this in the SQL Editor (replace the e-mail, in lowercase):
--      insert into public.site_admins (email) values ('owner@example.com') on conflict do nothing;
-- 3) The owner signs in and changes the password himself (admin page > Account).
-- 4) When he is able to sign in, remove yourself (and delete your user in Authentication > Users):
--      delete from public.site_admins where email = 'moadamraji2023@gmail.com';
