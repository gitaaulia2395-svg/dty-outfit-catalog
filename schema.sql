-- Jalankan seluruh SQL ini di Supabase SQL Editor.
create table if not exists public.collections (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 slug text not null unique,
 description text default '',
 cover_url text default '',
 created_at timestamptz not null default now()
);
create table if not exists public.items (
 id uuid primary key default gen_random_uuid(),
 collection_id uuid not null references public.collections(id) on delete cascade,
 name text not null,
 category text not null check (category in ('Boys','Ladies','Accessories')),
 catalog_url text default '',
 image_url text default '',
 created_at timestamptz not null default now()
);
alter table public.collections enable row level security;
alter table public.items enable row level security;
create policy "Public can read collections" on public.collections for select using (true);
create policy "Public can read items" on public.items for select using (true);
-- Replace admin email below with the one email that is allowed to edit.
create policy "Admin manages collections" on public.collections for all
 using (auth.jwt()->>'email' = 'your-email@example.com')
 with check (auth.jwt()->>'email' = 'your-email@example.com');
create policy "Admin manages items" on public.items for all
 using (auth.jwt()->>'email' = 'your-email@example.com')
 with check (auth.jwt()->>'email' = 'your-email@example.com');
insert into storage.buckets (id,name,public) values ('catalog-images','catalog-images',true)
on conflict (id) do nothing;
create policy "Public can view catalog images" on storage.objects for select
 using (bucket_id = 'catalog-images');
create policy "Admin can upload catalog images" on storage.objects for insert
 with check (bucket_id = 'catalog-images' and auth.jwt()->>'email' = 'your-email@example.com');
create policy "Admin can update catalog images" on storage.objects for update
 using (bucket_id = 'catalog-images' and auth.jwt()->>'email' = 'your-email@example.com');
create policy "Admin can delete catalog images" on storage.objects for delete
 using (bucket_id = 'catalog-images' and auth.jwt()->>'email' = 'your-email@example.com');
