import { useEffect, useState } from 'react';
import './ThinkingSteps.css';

interface ThinkingStepsProps {
  steps: string[];
  onDone?: () => void;
  /** ms between each step revealing — keeps the pace "unhurried," not instant. */
  stepDelay?: number;
}

export default function ThinkingSteps({ steps, onDone, stepDelay = 650 }: ThinkingStepsProps) {
  const [visibleCount, setVisibleCount] = useState(1);

  useEffect(() => {
    if (visibleCount >= steps.length) {
      const doneTimer = setTimeout(() => onDone?.(), stepDelay);
      return () => clearTimeout(doneTimer);
    }
    const timer = setTimeout(() => setVisibleCount((c) => c + 1), stepDelay);
    return () => clearTimeout(timer);
  }, [visibleCount, steps.length, stepDelay, onDone]);

  return (
    <ul className="thinking-steps">
      {steps.slice(0, visibleCount).map((step, i) => (
        <li key={step} className={i === visibleCount - 1 ? 'thinking-steps__active' : ''}>
          {step}
        </li>
      ))}
    </ul>
  );
}
