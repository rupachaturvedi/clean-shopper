import { useState } from 'react';
import { Link, useParams } from 'react-router-dom';
import Badge from '../components/Badge';
import '../components/Buttons.css';
import { useProducts } from '../data/products';
import './ProductDetailPage.css';

export default function ProductDetailPage() {
  const { slug } = useParams<{ slug: string }>();
  const { products, loading, error } = useProducts();
  const [saved, setSaved] = useState(false);

  if (loading) {
    return (
      <div className="pdp-shell">
        <BackLink />
        <p className="pdp-status">Loading product…</p>
      </div>
    );
  }

  if (error) {
    return (
      <div className="pdp-shell">
        <BackLink />
        <p className="pdp-status pdp-status--error">{error}</p>
      </div>
    );
  }

  const product = products.find((p) => p.id === slug);

  if (!product) {
    return (
      <div className="pdp-shell">
        <BackLink />
        <p className="pdp-status">
          We couldn't find that product. It may have been removed, or the link may be out of date.
        </p>
      </div>
    );
  }

  const isCaution = product.status === 'caution';

  function addToCart() {
    // Cart wiring comes later — this is a visual/interaction prototype for now.
    console.log('add to cart', product!.id);
  }

  return (
    <div className="pdp-shell">
      <BackLink />

      <div className="pdp">
        <div className="pdp__image">
          <Badge status={product.status} className="pdp__badge" />
          {product.imageUrl ? (
            <img src={product.imageUrl} alt={product.name} />
          ) : (
            <span aria-hidden="true">Product photo</span>
          )}
        </div>

        <div className="pdp__body">
          <p className="pdp__category">{product.category}</p>
          <p className="pdp__brand">{product.brand}</p>
          <h1 className="pdp__name">{product.name}</h1>
          <p className="pdp__price">{product.price}</p>
          <p className={`pdp__note${isCaution ? ' pdp__note--caution' : ''}`}>{product.note}</p>
          <p className="pdp__description">{product.description}</p>

          {product.tags.length > 0 && (
            <ul className="pdp__tags">
              {product.tags.map((tag) => (
                <li key={tag.label}>
                  <span
                    className={`pdp__dot pdp__dot--${tag.kind}`}
                    aria-hidden="true"
                  />
                  {tag.label}
                </li>
              ))}
            </ul>
          )}

          <div className="pdp__footer">
            <button type="button" className="btn btn-primary pdp__cta" onClick={addToCart}>
              Add to cart
            </button>
            <button
              type="button"
              className="btn-save"
              aria-pressed={saved}
              aria-label={saved ? `Remove ${product.name} from preferences` : `Save ${product.name} to preferences`}
              onClick={() => setSaved((s) => !s)}
            >
              {saved ? 'Saved' : 'Save'}
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}

function BackLink() {
  return (
    <Link to="/browse" className="pdp-back">
      ← Back to Browse
    </Link>
  );
}
