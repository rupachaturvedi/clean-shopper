import { useMemo, useState } from 'react';
import CategoryTabs from '../components/CategoryTabs';
import ProductCardBrowse from '../components/ProductCardBrowse';
import { CATEGORIES, useProducts } from '../data/products';
import './BrowsePage.css';

export default function BrowsePage() {
  const { products: allProducts, loading, error } = useProducts();
  const [activeCategory, setActiveCategory] = useState('All');
  const [savedIds, setSavedIds] = useState<Set<string>>(new Set());
  const [query, setQuery] = useState('');

  const products = useMemo(() => {
    return allProducts.filter((p) => {
      const matchesCategory = activeCategory === 'All' || p.category === activeCategory;
      const matchesQuery = p.name.toLowerCase().includes(query.toLowerCase());
      return matchesCategory && matchesQuery;
    });
  }, [allProducts, activeCategory, query]);

  function toggleSave(id: string) {
    setSavedIds((prev) => {
      const next = new Set(prev);
      next.has(id) ? next.delete(id) : next.add(id);
      return next;
    });
  }

  function addToCart(id: string) {
    // Cart wiring comes later — this is a visual/interaction prototype for now.
    console.log('add to cart', id);
  }

  return (
    <div>
      <header className="browse-header">
        <p className="eyebrow">Clean Shopper &middot; Browse</p>
        <h1 className="browse-title">Find something clean</h1>
        <div className="browse-search">
          <label className="visually-hidden" htmlFor="browse-search">
            Search products
          </label>
          <input
            id="browse-search"
            type="text"
            placeholder="Search dish soap, detergent, hand soap…"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
          />
        </div>
      </header>

      <div className="browse-shell">
        <CategoryTabs categories={CATEGORIES} active={activeCategory} onSelect={setActiveCategory} />

        {loading && <p className="browse-status">Loading products…</p>}

        {!loading && error && <p className="browse-status browse-status--error">{error}</p>}

        {!loading && !error && products.length === 0 && (
          <p className="browse-status">
            No products match "{query}" in {activeCategory}.
          </p>
        )}

        {!loading && !error && products.length > 0 && (
          <div className="product-grid">
            {products.map((product) => (
              <ProductCardBrowse
                key={product.id}
                product={product}
                saved={savedIds.has(product.id)}
                onToggleSave={toggleSave}
                onAddToCart={addToCart}
              />
            ))}
          </div>
        )}
      </div>
    </div>
  );
}
