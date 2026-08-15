import { useEffect, useState } from 'react';
import { isSupabaseConfigured, supabase } from '../lib/supabaseClient';

export type TagKind = 'verified' | 'caution' | 'neutral';

export interface ProductTag {
  label: string;
  kind: TagKind;
}

export interface Product {
  id: string;
  name: string;
  brand: string;
  category: string;
  price: string;
  /** Overlay badge on the browse card's photo. */
  status: 'verified' | 'caution';
  /** Browse card note line — switches to caution styling when status is 'caution'. */
  note: string;
  /** Longer 1-3 sentence description, shown on the product detail page. */
  description: string;
  /** Compact card's dotted tag list. */
  tags: ProductTag[];
  imageUrl: string | null;
}

export const CATEGORIES = [
  'All',
  'Dish Soap',
  'All-Purpose',
  'Laundry',
  'Personal Care',
  'Floor Care',
];

interface ProductRow {
  slug: string;
  name: string;
  brand: string;
  category: string;
  price: number;
  status: 'verified' | 'caution';
  note: string;
  description: string;
  tags: ProductTag[];
  image_url: string | null;
}

function rowToProduct(row: ProductRow): Product {
  return {
    id: row.slug,
    name: row.name,
    brand: row.brand,
    category: row.category,
    price: `$${row.price.toFixed(2)}`,
    status: row.status,
    note: row.note,
    description: row.description,
    tags: row.tags,
    imageUrl: row.image_url,
  };
}

interface UseProductsResult {
  products: Product[];
  loading: boolean;
  error: string | null;
}

/**
 * Catalog data lives in Supabase, not a static file — see docs/design.md's
 * "Data" section. This is fake-but-realistic seed data, not the result of
 * live research; the assistant's reasoning is still hand-authored too.
 */
export function useProducts(): UseProductsResult {
  const [products, setProducts] = useState<Product[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    let cancelled = false;

    async function load() {
      setLoading(true);
      setError(null);

      if (!isSupabaseConfigured || !supabase) {
        setError('No Supabase project connected yet. Add your project details to app/.env (see .env.example).');
        setProducts([]);
        setLoading(false);
        return;
      }

      const { data, error: queryError } = await supabase
        .from('products')
        .select('slug, name, brand, category, price, status, note, description, tags, image_url')
        .order('category', { ascending: true })
        .order('name', { ascending: true });

      if (cancelled) return;

      if (queryError) {
        setError(
          "Couldn't load products right now. Check that your Supabase project details are set in app/.env."
        );
        setProducts([]);
      } else {
        setProducts((data as ProductRow[]).map(rowToProduct));
      }
      setLoading(false);
    }

    load();
    return () => {
      cancelled = true;
    };
  }, []);

  return { products, loading, error };
}
