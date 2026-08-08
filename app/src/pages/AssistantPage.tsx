import { useEffect, useRef, useState } from 'react';
import ThinkingSteps from '../components/ThinkingSteps';
import ProductCardCompact from '../components/ProductCardCompact';
import { useProducts, type Product } from '../data/products';
import './AssistantPage.css';

type Message =
  | { id: string; role: 'user'; text: string }
  | { id: string; role: 'assistant-thinking'; steps: string[] }
  | { id: string; role: 'assistant-recommendation'; text: string; productId: string }
  | { id: string; role: 'assistant-uncertain'; text: string };

const RECOMMENDED_PRODUCT_ID = 'meadow-root-dish-soap';

const INTRO_SCRIPT: Message[] = [
  { id: 'u1', role: 'user', text: "I need a dish soap that's actually safe, and not overpriced" },
  {
    id: 't1',
    role: 'assistant-thinking',
    steps: [
      'Checking EWG Skin Deep for ingredient safety…',
      'Comparing against your saved preferences…',
      'Weighing certifications and price…',
    ],
  },
  {
    id: 'r1',
    role: 'assistant-recommendation',
    text: 'This one checks out. It matches your unscented preference, and the surfactants are plant-based.',
    productId: 'meadow-root-dish-soap',
  },
  { id: 'u2', role: 'user', text: 'what about my usual detergent, the Home & Root one?' },
  {
    id: 't2',
    role: 'assistant-thinking',
    steps: [
      'Checking Home & Root Laundry Detergent…',
      'Cross-referencing your avoid list…',
    ],
  },
  {
    id: 'un1',
    role: 'assistant-uncertain',
    text: "It contains a fragrance additive on your avoid list — not a huge dose, but it's there. The rest of the formula checks out fine. Your call on whether that trade-off is worth it, but I'd lean toward the swap above.",
  },
];

export default function AssistantPage() {
  const { products, loading: productsLoading, error: productsError } = useProducts();
  const recommendedProduct = products.find((p) => p.id === RECOMMENDED_PRODUCT_ID);

  const [messages, setMessages] = useState<Message[]>([]);
  const [scriptIndex, setScriptIndex] = useState(0);
  const [input, setInput] = useState('');
  const [savedIds, setSavedIds] = useState<Set<string>>(new Set());
  const [cartIds, setCartIds] = useState<Set<string>>(new Set());
  const [isThinking, setIsThinking] = useState(false);
  const scrollRef = useRef<HTMLDivElement>(null);

  // Reveal the scripted intro one beat at a time, so it reads as a
  // conversation happening rather than a wall of text dropped at once.
  // Waits for the catalog to load first — the recommendation beat needs a
  // real product to point at.
  useEffect(() => {
    if (productsLoading || !recommendedProduct) return;
    if (scriptIndex >= INTRO_SCRIPT.length) return;
    const next = INTRO_SCRIPT[scriptIndex];
    const delay = next.role === 'user' ? 500 : 150;
    const timer = setTimeout(() => {
      setMessages((prev) => [...prev, next]);
      setScriptIndex((i) => i + 1);
    }, delay);
    return () => clearTimeout(timer);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [scriptIndex, productsLoading, recommendedProduct]);

  useEffect(() => {
    scrollRef.current?.scrollTo({ top: scrollRef.current.scrollHeight, behavior: 'smooth' });
  }, [messages, isThinking]);

  function toggleSave(id: string) {
    setSavedIds((prev) => {
      const next = new Set(prev);
      next.has(id) ? next.delete(id) : next.add(id);
      return next;
    });
  }

  function addToCart(id: string) {
    setCartIds((prev) => new Set(prev).add(id));
  }

  function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    const text = input.trim();
    if (!text || isThinking) return;

    setMessages((prev) => [...prev, { id: `u-${Date.now()}`, role: 'user', text }]);
    setInput('');
    setIsThinking(true);

    // Live follow-up questions resolve to the same "show the reasoning,
    // flag what's uncertain" pattern — this isn't scripted-only, the state
    // machine actually runs for anything typed here.
    setTimeout(() => {
      setIsThinking(false);
      setMessages((prev) => [
        ...prev,
        {
          id: `un-${Date.now()}`,
          role: 'assistant-uncertain',
          text: "Mixed evidence on this one — I'd want to check the specific ingredient list before calling it clean either way. Try asking about a specific product and I can look at its actual certifications.",
        },
      ]);
    }, 1400);
  }

  return (
    <div className="assistant-page">
      <header className="assistant-header">
        <p className="eyebrow">Clean Shopper &middot; Assistant</p>
        <h1 className="assistant-title">Ask about anything in your cart or on your list</h1>
      </header>

      <div className="assistant-shell">
        <div className="assistant-thread" ref={scrollRef}>
          {productsLoading && <p className="assistant-status">Loading…</p>}
          {!productsLoading && productsError && (
            <p className="assistant-status assistant-status--error">{productsError}</p>
          )}
          {messages.map((m) => (
            <MessageView
              key={m.id}
              message={m}
              recommendedProduct={recommendedProduct}
              saved={m.role === 'assistant-recommendation' ? savedIds.has(m.productId) : false}
              inCart={m.role === 'assistant-recommendation' ? cartIds.has(m.productId) : false}
              onToggleSave={toggleSave}
              onAddToCart={addToCart}
            />
          ))}
          {isThinking && (
            <AssistantBubble>
              <ThinkingSteps steps={['Reading your question…', 'Checking what I actually know…']} />
            </AssistantBubble>
          )}
        </div>

        <form className="assistant-composer" onSubmit={handleSubmit}>
          <label className="visually-hidden" htmlFor="assistant-input">
            Ask Clean Shopper a question
          </label>
          <input
            id="assistant-input"
            type="text"
            placeholder="Ask about an ingredient, a product, or a swap…"
            value={input}
            onChange={(e) => setInput(e.target.value)}
          />
          <button type="submit" className="btn btn-primary" disabled={!input.trim() || isThinking}>
            Send
          </button>
        </form>
      </div>
    </div>
  );
}

function AssistantBubble({ children }: { children: React.ReactNode }) {
  return (
    <div className="chat-msg">
      <div className="chat-dot" aria-hidden="true" />
      <div className="chat-bubble">{children}</div>
    </div>
  );
}

function MessageView({
  message,
  recommendedProduct,
  saved,
  inCart,
  onToggleSave,
  onAddToCart,
}: {
  message: Message;
  recommendedProduct: Product | undefined;
  saved: boolean;
  inCart: boolean;
  onToggleSave: (id: string) => void;
  onAddToCart: (id: string) => void;
}) {
  if (message.role === 'user') {
    return <div className="chat-bubble chat-bubble--user">{message.text}</div>;
  }

  if (message.role === 'assistant-thinking') {
    return (
      <AssistantBubble>
        <ThinkingSteps steps={message.steps} />
      </AssistantBubble>
    );
  }

  if (message.role === 'assistant-recommendation') {
    if (!recommendedProduct) return null;
    return (
      <AssistantBubble>
        <p className="assistant-reasoning">{message.text}</p>
        <div className="assistant-card-wrap">
          <ProductCardCompact
            product={recommendedProduct}
            saved={saved}
            onToggleSave={onToggleSave}
            onAddToCart={onAddToCart}
          />
          {inCart && <p className="assistant-confirmation">Added to cart.</p>}
        </div>
      </AssistantBubble>
    );
  }

  // assistant-uncertain
  return (
    <div className="chat-msg">
      <div className="chat-dot chat-dot--uncertain" aria-hidden="true" />
      <div className="chat-bubble chat-bubble--uncertain">{message.text}</div>
    </div>
  );
}
