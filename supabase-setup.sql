-- HAVAR website database setup
create extension if not exists pgcrypto;

create table if not exists public.havar_site_content (
  id integer primary key default 1 check (id = 1),
  content jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

create table if not exists public.havar_products (
  id uuid primary key default gen_random_uuid(),
  name_en text not null,
  name_am text not null default '',
  category_en text not null default 'Flowers',
  category_am text not null default '',
  description_en text not null default '',
  description_am text not null default '',
  price text not null default '',
  image_url text not null default '',
  sort_order integer not null default 0,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.havar_site_content enable row level security;
alter table public.havar_products enable row level security;

drop policy if exists "Public can read HAVAR site content" on public.havar_site_content;
create policy "Public can read HAVAR site content" on public.havar_site_content
for select using (true);

drop policy if exists "Admin can manage HAVAR site content" on public.havar_site_content;
create policy "Admin can manage HAVAR site content" on public.havar_site_content
for all to authenticated
using (lower(auth.jwt() ->> 'email') = 'bezatsehaye090@gmail.com')
with check (lower(auth.jwt() ->> 'email') = 'bezatsehaye090@gmail.com');

drop policy if exists "Public can read active HAVAR products" on public.havar_products;
create policy "Public can read active HAVAR products" on public.havar_products
for select using (active = true);

drop policy if exists "Admin can manage HAVAR products" on public.havar_products;
create policy "Admin can manage HAVAR products" on public.havar_products
for all to authenticated
using (lower(auth.jwt() ->> 'email') = 'bezatsehaye090@gmail.com')
with check (lower(auth.jwt() ->> 'email') = 'bezatsehaye090@gmail.com');

insert into public.havar_site_content (id, content)
values (1, jsonb_build_object(
  'hero_title_en', 'A little beauty, for every occasion.',
  'hero_title_am', 'ለእያንዳንዱ ልዩ ቀን ውበት።',
  'hero_tag_en', 'Thoughtful flowers. Beautiful moments.',
  'hero_tag_am', 'በፍቅር የተዘጋጁ አበቦች።',
  'telegram_natural', 'https://t.me/havar1122natural',
  'telegram_general', 'https://t.me/fikirhavar',
  'phone', '',
  'primary_color', '#f4cf32',
  'accent_color', '#e9b7b4'
))
on conflict (id) do nothing;

-- Public image bucket. Upload/delete is restricted to the admin email.
insert into storage.buckets (id, name, public)
values ('havar-images', 'havar-images', true)
on conflict (id) do nothing;

drop policy if exists "Public can view HAVAR images" on storage.objects;
create policy "Public can view HAVAR images" on storage.objects
for select using (bucket_id = 'havar-images');

drop policy if exists "HAVAR admin can upload images" on storage.objects;
create policy "HAVAR admin can upload images" on storage.objects
for insert to authenticated
with check (
  bucket_id = 'havar-images'
  and lower(auth.jwt() ->> 'email') = 'bezatsehaye090@gmail.com'
);

drop policy if exists "HAVAR admin can update images" on storage.objects;
create policy "HAVAR admin can update images" on storage.objects
for update to authenticated
using (bucket_id = 'havar-images' and lower(auth.jwt() ->> 'email') = 'bezatsehaye090@gmail.com')
with check (bucket_id = 'havar-images' and lower(auth.jwt() ->> 'email') = 'bezatsehaye090@gmail.com');

drop policy if exists "HAVAR admin can delete images" on storage.objects;
create policy "HAVAR admin can delete images" on storage.objects
for delete to authenticated
using (bucket_id = 'havar-images' and lower(auth.jwt() ->> 'email') = 'bezatsehaye090@gmail.com');
