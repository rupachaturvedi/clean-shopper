-- ============================================================================
-- Clean Shopper — Product detail fields
-- ============================================================================
-- Adds the two fields the Product Detail Page needs that the card view
-- doesn't: `brand` (derived from the existing "Brand Name + descriptor"
-- product naming convention) and `description` (a fuller product
-- description for the detail page, distinct from the short ingredient-
-- safety `note` shown on cards). Stays a single-table catalog — see the
-- design note at the top of 0001_products.sql.
-- ============================================================================

alter table public.products
  add column brand text not null default '',
  add column description text not null default '';
