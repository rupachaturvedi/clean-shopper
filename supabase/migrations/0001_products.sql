-- ============================================================================
-- Clean Shopper — Products
-- ============================================================================
-- Single-table catalog for the demo build. tags is a small denormalized
-- jsonb array ([{label, kind}]) rather than a join table — the catalog is
-- small and the tag list per product is short and doesn't need independent
-- querying yet. Revisit if tags need their own lifecycle (e.g. a shared
-- certifications table) later.
-- ============================================================================

create extension if not exists pgcrypto;

create table public.products (
  id          uuid primary key default gen_random_uuid(),
  slug        text not null unique,
  name        text not null,
  category    text not null,
  price       numeric(10,2) not null,
  status      text not null check (status in ('verified', 'caution')),
  note        text not null,
  tags        jsonb not null default '[]'::jsonb,
  image_url   text,
  created_at  timestamptz not null default now()
);

create index products_category_idx on public.products (category);

-- Public demo data — readable by anyone with the anon key, no writes from
-- the client. This matches the app's current scope (browse + a scripted/
-- research-backed assistant), not a real storefront with user-owned data.
alter table public.products enable row level security;

create policy "Public read access"
  on public.products
  for select
  using (true);
