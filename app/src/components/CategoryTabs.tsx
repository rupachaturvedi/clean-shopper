import './CategoryTabs.css';

interface CategoryTabsProps {
  categories: string[];
  active: string;
  onSelect: (category: string) => void;
}

export default function CategoryTabs({ categories, active, onSelect }: CategoryTabsProps) {
  return (
    <nav className="category-tabs" aria-label="Product category">
      {categories.map((category) => (
        <button
          key={category}
          type="button"
          className="category-tab"
          aria-current={category === active}
          onClick={() => onSelect(category)}
        >
          {category}
        </button>
      ))}
    </nav>
  );
}
