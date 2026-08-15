import { Link } from 'react-router-dom';
import type { Product } from '../data/products';
import Badge from './Badge';
import './Buttons.css';
import './ProductCardBrowse.css';

interface ProductCardBrowseProps {
  product: Product;
  saved: boolean;
  onToggleSave: (id: string) => void;
  onAddToCart: (id: string) => void;
}

export default function ProductCardBrowse({
  product,
  saved,
  onToggleSave,
  onAddToCart,
}: ProductCardBrowseProps) {
  const isCaution = product.status === 'caution';

  return (
    <article className="pc">
      <Link to={`/product/${product.id}`} className="pc__link">
        <div className="pc__image">
          <Badge status={product.status} className="pc__badge" />
          {product.imageUrl ? (
            <img src={product.imageUrl} alt={product.name} loading="lazy" />
          ) : (
            <span aria-hidden="true">Product photo</span>
          )}
        </div>
        <div className="pc__body">
          <p className="pc__category">{product.category}</p>
          <h2 className="pc__name">{product.name}</h2>
          <p className="pc__price">{product.price}</p>
          <p className={`pc__note${isCaution ? ' pc__note--caution' : ''}`}>{product.note}</p>
        </div>
      </Link>
      <div className="pc__footer">
        <button
          type="button"
          className="btn btn-primary pc__cta"
          onClick={(e) => {
            e.stopPropagation();
            onAddToCart(product.id);
          }}
        >
          Add to cart
        </button>
        <SaveToggleText saved={saved} onToggle={() => onToggleSave(product.id)} name={product.name} />
      </div>
    </article>
  );
}

/** The browse card's Save button is a text pill, not the icon toggle —
 *  it carries equal visual weight to "Add to cart" per docs/design.md. */
function SaveToggleText({
  saved,
  onToggle,
  name,
}: {
  saved: boolean;
  onToggle: () => void;
  name: string;
}) {
  return (
    <button
      type="button"
      className="btn-save"
      aria-pressed={saved}
      aria-label={saved ? `Remove ${name} from preferences` : `Save ${name} to preferences`}
      onClick={(e) => {
        e.stopPropagation();
        onToggle();
      }}
    >
      {saved ? 'Saved' : 'Save'}
    </button>
  );
}
