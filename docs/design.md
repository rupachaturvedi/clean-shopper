# Clean Shopper — Design System

## Design intent

Reassuring, warm, unhurried — even when it's checking your labels.

Clean Shopper helps someone cut through confusing packaging and unverified "clean" claims. The person using it has usually been burned by marketing before, so the product earns trust by showing its reasoning, at a pace that never feels rushed. It should feel like a knowledgeable friend, not a lab report and not another eco-marketing site.

This document is the shared visual reference for every screen, component, and interaction in Clean Shopper. Bring it into any Claude conversation working on this product to keep the output visually consistent.

---

## Color palette

Terracotta carries the brand. Green (sage) is reserved for exactly one job — marking a claim as independently verified — so it stays meaningful instead of turning into generic "eco" decoration.

| Token | Role | Hex | Usage |
|---|---|---|---|
| `--clay` | Primary | `#B85C3E` | CTAs, links, active states, brand accents |
| `--clay-deep` | Primary deep | `#8C4530` | Hover states, text on terracotta wash |
| `--terracotta-wash` | Primary soft | `#F0D4C4` | Highlighted / "confident" cards |
| `--cream` | Background | `#FAF6F0` | Page background |
| `--sand` | Surface | `#F0E8DD` | Card and panel surfaces |
| `--sand-line` | Border (decorative) | `#E4D8C8` | Content-grouping borders (e.g. outer card) — not a required control boundary |
| `--sand-line-strong` | Border (functional) | `#A38260` | Any border that IS the only way to perceive an interactive control's shape (icon buttons with no fill difference from background). WCAG 1.4.11 non-text contrast, 3:1 minimum |
| `--charcoal` | Text primary | `#2E2620` | Body text, headlines — warm near-black, never pure black |
| `--taupe` | Text secondary | `#6B5F53` | Meta text, timestamps, captions. Darkened from the brand-strength `#7A6E62` swatch to clear WCAG AA (4.5:1) on sand surfaces |
| `--sage` | Verified/trust | `#456039` | Certification badges, "verified" checkmarks — reserved for confirmed claims only. Darkened from brand-strength `#6B8A5A` to clear AA on its wash |
| `--sage-wash` | Verified background | `#E4EADD` | Background for verified badges |
| `--mustard` | Caution | `#7F5D20` | Flagging an ingredient the user is avoiding — a caution, not an alarm. Darkened from brand-strength `#C99A3E` to clear AA |
| `--mustard-wash` | Caution background | `#F5E9D2` | Background for caution badges |
| `--brick` | Error | `#A8503D` | Real system errors only — never used for ingredient flags |

**Why some tokens are darker than the "brand" swatch:** taupe, sage, and mustard each have a brand-strength value and a text-safe value. The darker value is what ships in every component — it's what actually clears WCAG AA contrast wherever it carries text or sits on a tinted background. Never reintroduce the lighter brand-strength versions as text color; they were checked and they fail.

---

## Typography

- **Headlines:** Fraunces (serif), weight 500–600. Warm and a little crafted — reads like a well-made label, not a tech product.
- **Body & UI text:** Karla (sans), weight 400/600. Humanist and quiet, sits under the serif without competing.

| Level | Font | Size | Weight | Use |
|---|---|---|---|---|
| Display | Fraunces | 40–48px | 600 | Hero moments only |
| H2 | Fraunces | 28–32px | 500 | Section headers |
| H3 | Fraunces | 19–21px | 500 | Product names, card titles |
| Body | Karla | 16px | 400 | Base reading text, 1.6 line height |
| Small / meta | Karla | 12.5–14px | 400 | Labels, timestamps, captions |
| Button / label | Karla | 14–15px | 600 | CTAs, buttons, tabs |

Font files are bundled locally (`assets/fonts/fraunces.woff2`, `assets/fonts/karla.woff2`) and loaded via `@font-face` — never a webfont CDN link, since the product should work offline-first and CDN links risk silent fallback.

---

## Spacing & density

Base unit: 8px. Scale: 8 / 16 / 24 / 32 / 48 / 64 / 96.

Spacious and unhurried everywhere, including comparisons and browse grids — this is a deliberate choice, not a default. Even the densest layout (the "dense list" browse variant, built for scanning search results) keeps generous row padding and clear dividers rather than cramming. Nothing in Clean Shopper should feel like a spreadsheet.

---

## Components

### Product card (`.pc`)
The core reusable component. Badge lives on the photo (where trust decisions actually happen), not buried in the body copy. Two CTAs of equal visual weight: "Add to cart" leads, "Save" follows — reflecting that saving a preference is a first-class action here, not an afterthought.

- 16px rounded corners, `--sand-line` border (decorative)
- Photo: 16:10, `--sand` background, badge overlaid top-left with a subtle shadow so it reads regardless of what's under it
- Name in Fraunces 500/20px
- Price in `--clay-deep`, bold
- Footer: primary CTA (filled `--clay` pill) + secondary "Save" (outlined, `--sand-line-strong` border since it's a functional control boundary)

### Badges
Pill-shaped, icon + label, never color alone:
- **Verified** — `✓` + `--sage` text on `--sage-wash`
- **Caution** — `⚠` + `--mustard` text on `--mustard-wash`

### Preference chips
Rounded pills for avoided ingredients, trusted brands, certifications. Toggle state (`aria-pressed`) shifts to `--terracotta-wash` background with `--clay-deep` text and bold weight — never color alone, the weight change carries meaning too.

### Category tabs
Active tab: filled `--clay` pill, white text. Inactive: transparent, `--taupe` text, `--sand` hover background.

### Dense list row
For scanning contexts (search results, comparisons): thumbnail, name, meta line with inline verified/caution icon, price in Fraunces, icon-only actions. No pill badges here — the icon + color in the meta line carries the same information more compactly.

---

## AI state patterns

Clean Shopper's core value is verifying claims that are usually vague or misleading. The AI's reasoning stays visible by design — nothing gets smoothed over or hidden behind a generic loading spinner.

- **Thinking / researching:** progressive labeled steps ("Checking EWG Skin Deep…" → "Comparing to your saved preferences…"), not a spinner.
- **Suggesting:** the recommendation appears with its reasoning already expanded beneath it, never collapsed. Verified checkmarks attach inline to the specific claim they confirm.
- **Confident:** full `--terracotta-wash` accented card, one clear CTA.
- **Uncertain:** muted, dashed border instead of solid, paired with plain language ("mixed evidence on this one") and the `--mustard` caution color. Never hidden.
- **Acting** (added to cart, saved a preference): a small, quiet confirmation — checkmark or gentle color shift, not a toast popup.

---

## Accessibility

Every color pairing in this system — text on its background, badge text on its fill, borders that double as a control's only visible boundary — has been checked against WCAG AA using the `accessibility-check` skill. Run it again on any new component or color combination before shipping; don't assume a passing pairing elsewhere in the system still passes in a new context (a caption color that's fine on cream can fail on a tinted card).

Known judgment calls, not violations:
- `--sand-line` (decorative card border) sits below 3:1 against cream. This is intentional — it's a content-grouping border, not an interactive control boundary, so WCAG 1.4.11 doesn't strictly require it. `--sand-line-strong` exists specifically for the cases that DO require it (icon button outlines).
- Disabled buttons (e.g. the assistant composer's Send button when the input is empty) fall below 4.5:1 by design — WCAG explicitly exempts inactive UI components from contrast requirements. Don't "fix" a disabled state's contrast; fix whether it should be disabled at all.

**Heading structure:** every page keeps a clean `h1 → h2` outline with no skipped levels — product card names are `<h2>`, not `<h3>`, even though visually they're smaller than the page title. Screen reader users navigate by heading level, not visual size, so a skipped level breaks navigation even when nothing looks wrong on screen. Check this on every new page.

---

## Selected directions

Two rounds of exploration narrowed to these decisions. Build against these, not the other variants still sitting in `variants.html` — those stay in the file as a record of what was considered, not as alternatives still in play.

| Surface | Component | Why |
|---|---|---|
| Browse page | **Category tabs** layout | Full 3-column grid, no sidebar competing for width. Reads as browsing/discovery rather than a filtered search, which matches how someone explores a new category. |
| Browse page | **Product Card — Browse** (badge-on-photo, `.pc`) | Verification sits on the image, where the trust decision actually happens, not buried in body text. Two equal-weight CTAs (Add to cart, Save) since saving a preference is a first-class action here. |
| AI assistant UI | **Product Card — Compact** (side-by-side, `.pc-compact`) | Narrower footprint fits a chat/results rail. Price moves up next to the name so a quick glance answers "how much" without reading the whole card. Tags shown as a dotted list instead of pills, since pills at this width would crowd or wrap. |

---

## Component list & specs

### Page — Browse (category tabs)

**File:** `browse-tabs.html` · **CSS:** `assets/browse.css` (`.browse-header`, `.category-tabs`, `.product-grid`)

**Anatomy**
1. Header — eyebrow label, `<h1>` page title, search input
2. Category tab bar — horizontal row of pill buttons, one `aria-current="true"` at a time
3. Product grid — `.pc` cards, 3 columns desktop / 2 tablet (≤900px) / 1 mobile (≤600px), 24px gap

**Specs**
- Shell max-width 1100px, centered, 32px side padding
- Tab bar: 8px gap between tabs, bottom border `--surface-line`, 20px padding below the border
- Active tab: filled `--accent` pill, white text
- Inactive tab: transparent, `--text-muted`, hovers to `--surface` background + `--text`
- Search input: pill-shaped, `--surface` background, no visible label (use a `sr-only`/`visually-hidden` `<label>` — never placeholder-as-label)

**States**
- Tab click swaps `aria-current` on all tabs (only one true at a time) — this is the filtering signal; wire the actual grid filtering to this same attribute when the browse page becomes dynamic
- Focus-visible outline (`--accent-deep`, 2px, 2px offset) on every tab and the search input

**Accessibility**
- Tab bar is a `<nav>` with `aria-label="Product category"`; each tab is a real `<button>`, not a styled `<a>` or `<div>`
- `aria-current="true"` communicates the active tab to assistive tech — don't rely on the fill color alone

---

### Component — Product Card, Browse (`.pc`)

**Used on:** Browse page (category tabs layout) · **CSS:** `assets/product-card.css`

**Anatomy**
1. Photo (`.pc__image`) — 16:10, `--surface` background, badge overlaid top-left (`.pc__badge`)
2. Category label (`.pc__category`) — small, `--text-muted`
3. Name (`.pc__name`) — Fraunces 500/20px
4. Price (`.pc__price`) — 17px/600, `--accent-deep`
5. Note (`.pc__note`) — ingredient/status line, 13px `--text-muted`; caution state (`.pc__note--caution`) switches to `--mustard`/600 weight
6. Footer (`.pc__footer`) — two buttons: primary CTA (`.pc__cta`, flex:1) + Save (`.pc__save`, fixed width, outlined)

**Specs**
- Card: 16px border radius, 1px `--sand-line` border (decorative — see Accessibility note in the palette section)
- Badge: absolute top:12px/left:12px, drop shadow `0 1px 3px rgba(46,38,32,0.14)` so it reads against any photo
- Body padding: 20px sides/bottom, 22px top... (20px 22px 22px)
- Footer buttons: 10px gap, Save button border uses `--sand-line-strong` (functional boundary, not `--sand-line`)

**States**
- Verified: `.pc__badge` = `.badge-verified` (✓, sage), note stays neutral `--text-muted`
- Caution: `.pc__badge` = `.badge-caution` (⚠, mustard), note switches to `.pc__note--caution`
- Save button hover: border + text shift to `--accent`/`--accent-deep`
- Focus-visible on both footer buttons

**Accessibility**
- Badge uses icon + text, never color alone
- Card image is `aria-hidden="true"` with the "Product photo" placeholder text hidden from assistive tech until real photography replaces it — remove `aria-hidden` once real `<img>` with real `alt` text is in place

---

### Component — Product Card, Compact (`.pc-compact`)

**Used on:** AI assistant UI (chat/results rail) · **CSS:** `assets/product-card.css` (added alongside `.pc`)

**Anatomy**
1. Photo (`.pc-compact__image`) — fixed 128px leading square, `--surface` background
2. Top row (`.pc-compact__top`) — category + name stacked on the left, price on the right, space-between
3. Tag list (`.pc-compact__tags`) — dotted list: colored dot + label, not pills
4. Footer (`.pc-compact__footer`) — primary CTA (`.pc-compact__cta`) + `.btn-icon` save toggle

**Specs**
- Card: flex row, `align-items: stretch` so the photo fills the full card height regardless of body content length
- Body padding: 16px 18px
- Name: Fraunces 500/17px (one size down from the browse card's 20px — this card lives in a narrower, denser context)
- Tag dots: 6px circle — `--sage` for verified, `--mustard` for caution, `--sand-line-strong` for neutral/informational tags (unscented, plant-based, etc.)
- CTA: smaller than the browse card's — 8px 16px padding, 13.5px text — sized for the narrower footprint, not full-width prominence

**States**
- Same verified/caution logic as the browse card, expressed through dot color instead of a photo badge (there's no room for an overlaid badge at 128px width)
- Save action reuses the existing `.btn-icon` circular toggle (already spec'd — see below) rather than a second text button, to keep the compact card's footer from crowding

**Accessibility**
- Each tag's dot is decorative (`aria-hidden`); the label text is what assistive tech reads, so don't encode meaning in dot color alone — the word "Verified" or "Caution" (or the relevant claim) must appear in the visible label text itself, not just implied by dot color

**Build note:** this component doesn't have a live page yet — it was proven out in `variants.html` (as `.v2`) and formalized into production classes (`.pc-compact`) in `assets/product-card.css`. Build its first real page against these classes, not by copying the old `.v2__*` markup.

---

### Shared components

**Badge** (`.badge`, `.badge-verified`, `.badge-caution`)
Pill, icon + label, 12px/600. Verified = sage on sage-wash; caution = mustard on mustard-wash. Used standalone (compact card's neutral badges) and overlaid on photos (browse card).

**Button — Primary** (`.btn.btn-primary`)
Filled `--accent` pill, white text, 14px/600, 10px/20px padding. Hover → `--accent-deep`. This is "Add to cart" everywhere it appears.

**Button — Save (outlined)** (`.pc__save` / `.pc-compact` context)
Outlined pill, `--sand-line-strong` border (functional boundary), `--text` label. Hover shifts border + text to accent. Used when Save needs equal visual weight to the primary CTA (browse card).

**Button — Icon toggle** (`.btn-icon`)
40px circle, `--sand-line-strong` border, `--text-muted` icon. `aria-pressed` toggles between ♡ (not saved) and ♥ (saved) with a `--terracotta-wash` fill + `--accent-deep` icon when pressed. Used when Save is a secondary, lower-emphasis action (compact card).

**Category tab** (`.category-tab`)
See Browse page spec above — the only nav-style component in the system so far.

---

## Data

The product catalog is a real database now, not a static file — `app/src/data/products.ts` exports a `useProducts()` hook that queries a Supabase `products` table (schema in `supabase/migrations/0001_products.sql`, seed data in `supabase/seed.sql`).

**What's real and what isn't, as of this stage:**
- The catalog (~26 products across the five categories) is **fake but realistic** — hand-authored, not pulled from any real retailer or ingredient database.
- The `verified`/`caution` status, notes, and tags are **hand-authored, not researched**. No live web search or EWG Skin Deep integration is happening yet — that's a distinct, larger phase (a real backend, an Anthropic API key held server-side, EWG has no public API so it'd go through Claude's web-search tool). Don't treat the current assistant's reasoning as a template for what "real" verification will look like — it's a placeholder for that behavior, not an early version of it.
- Product photography is real, sourced from Unsplash, one representative photo per category (not a unique photo per SKU): dish soap ([Curology](https://unsplash.com/@curology)), all-purpose ([Crystal Chabot](https://unsplash.com/@crystalphotograghy)), laundry ([Anton Savinov](https://unsplash.com/@tonchik)), personal care ([Kaeme](https://unsplash.com/@hellokaeme)), floor care ([James Lo](https://unsplash.com/@olsemaj)). All used under the Unsplash License (free, commercial use, attribution not required — credited here anyway as good practice).

**Setup:** `app/.env` needs `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` from your own Supabase project (see `app/.env.example`). Without them, both pages render a plain-language "no project connected" message instead of crashing — don't remove that fallback, `createClient()` throws synchronously on an empty URL and will take down the whole app if it's ever called without checking `isSupabaseConfigured` first (`app/src/lib/supabaseClient.ts`).

---

Extend this file — not a separate document — as new screens, states, and components get built. If something needs a token or pattern that isn't here, settle it, then add it here before it ships in more than one place.
