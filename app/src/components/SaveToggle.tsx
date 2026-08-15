import './Buttons.css';

interface SaveToggleProps {
  saved: boolean;
  onToggle: () => void;
  label: string;
}

export default function SaveToggle({ saved, onToggle, label }: SaveToggleProps) {
  return (
    <button
      type="button"
      className="btn-icon"
      aria-pressed={saved}
      aria-label={saved ? `Remove ${label} from preferences` : `Save ${label} to preferences`}
      onClick={(e) => {
        e.stopPropagation();
        onToggle();
      }}
    >
      {saved ? '♥' : '♡'}
    </button>
  );
}
