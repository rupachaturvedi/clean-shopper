import { Link } from 'react-router-dom';
import type { Product } from '../data/products';
import SaveToggle from './SaveToggle';
import './Buttons.css';
import './ProductCardCompact.css';

interface ProductCardCompactProps {
  product: Product;
  saved: boolean;
  onToggleSave: (id: string) => void;
  onAddToCart: (id: string) => void;
}

export default function ProductCardCompact({
  product,
  saved,
  onToggleSave,
  onAddToCart,
}: ProductCardCompactProps) {
  return (
    <article className="pc-compact">
      <Link to={`/product/${product.id}`} className="pc-compact__link">
        <div className="pc-compact__image">
          {product.imageUrl ? (
            <img src={product.imageUrl} alt={product.name} loading="lazy" />
          ) : (
            <span aria-hidden="true">Photo</span>
          )}
        </div>
        <div className="pc-compact__body">
          <div className="pc-compact__top">
            <div>
              <p className="pc-compact__category">{product.category}</p>
              <h2 className="pc-compact__name">{product.name}</h2>
            </div>
            <span className="pc-compact__price">{product.price}</span>
          </div>
          <ul className="pc-compact__tags">
            {product.tags.map((tag) => (
              <li key={tag.label}>
                <span className={`pc-compact__dot pc-compact__dot--${tag.kind}`} aria-hidden="true" />
                {tag.label}
              </li>
            ))}
          </ul>
        </div>
      </Link>
      <div className="pc-compact__footer">
        <button
          type="button"
          className="btn btn-primary pc-compact__cta"
          onClick={(e) => {
            e.stopPropagation();
            onAddToCart(product.id);
          }}
        >
          Add to cart
        </button>
        <SaveToggle
          saved={saved}
          onToggle={() => onToggleSave(product.id)}
          label={product.name}
        />
      </div>
    </article>
  );
}
