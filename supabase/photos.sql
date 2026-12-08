-- Hôtel Miramar Tanger: photo manager (add / delete / reorder photos from the admin page)
-- HOW TO USE: Supabase dashboard (project hotel-miramar!) > SQL Editor > New query > paste ALL of this > Run.
-- Run setup.sql first (it creates the is_admin() function used here). Safe to run twice.

create table if not exists public.site_photos (
  id         bigint generated always as identity primary key,
  section    text not null check (section in ('gallery','dining','r1','r2','r3','r4','r5')),
  path       text not null check (char_length(path) <= 200),
  sort       int  not null default 0,
  created_at timestamptz not null default now()
);
create index if not exists site_photos_section_idx on public.site_photos (section, sort);

alter table public.site_photos enable row level security;
drop policy if exists "photos read"  on public.site_photos;
drop policy if exists "photos admin" on public.site_photos;
create policy "photos read"  on public.site_photos for select to anon, authenticated using (true);
create policy "photos admin" on public.site_photos for all    to authenticated using (public.is_admin()) with check (public.is_admin());

grant select on public.site_photos to anon;
grant select, insert, update, delete on public.site_photos to authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;

-- Storage bucket for the uploaded photos (public to read, only the admin can add or delete)
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('site-images', 'site-images', true, 5242880, array['image/jpeg','image/png','image/webp'])
on conflict (id) do update set public = true, file_size_limit = 5242880, allowed_mime_types = array['image/jpeg','image/png','image/webp'];

drop policy if exists "site-images read"   on storage.objects;
drop policy if exists "site-images insert" on storage.objects;
drop policy if exists "site-images update" on storage.objects;
drop policy if exists "site-images delete" on storage.objects;
create policy "site-images read"   on storage.objects for select to anon, authenticated using (bucket_id = 'site-images');
create policy "site-images insert" on storage.objects for insert to authenticated with check (bucket_id = 'site-images' and public.is_admin());
create policy "site-images update" on storage.objects for update to authenticated using (bucket_id = 'site-images' and public.is_admin());
create policy "site-images delete" on storage.objects for delete to authenticated using (bucket_id = 'site-images' and public.is_admin());
