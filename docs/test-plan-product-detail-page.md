# Test Plan — Product Detail Page (PDP)

Scope: the new `/product/:slug` route and `ProductDetailPage` component, plus the click-through changes to `ProductCardBrowse` (Browse page) and `ProductCardCompact` (Assistant chat rail) that make cards navigate to it. Reference: `docs/design.md`. Product identity in this app is the `slug` field (exposed as `Product.id` in `app/src/data/products.ts`); status is either `verified` or `caution`; catalog spans five categories (Dish Soap, All-Purpose, Laundry, Personal Care, Floor Care).

As with CS-001, each test case below lists Step / Action / Expected Result where the case has more than one meaningful step, a Priority, and a one-line Pass/Fail criterion. Findings should be reported PASS/FAIL/PARTIAL with a summary table, same as CS-001.

---

## 1. Navigation in

### PDP-001 — Browse card navigates to the correct product
Priority: High

| Step | Action | Expected Result |
|---|---|---|
| 1 | On Browse, note the name and slug-implied identity of a verified product (e.g. a Dish Soap card) | Card renders normally with badge, name, price |
| 2 | Click anywhere on the card body (image, name, category, price, note — not a button) | Browser navigates to `/product/<that product's slug>` |
| 3 | Compare the detail page's product name, brand, and price to the card just clicked | All three match the source card exactly |

Pass/Fail: navigating from any Browse card lands on the detail page for that same product, not a different one and not a 404.

### PDP-002 — Assistant chat rail (compact) card navigates to the correct product
Priority: High

Same as PDP-001, run against a `ProductCardCompact` result surfaced in the Assistant page's chat rail. Click the card body (photo, name/category block, tag list, price) rather than a button.

Pass/Fail: same as PDP-001, using the compact card as the entry point.

### PDP-003 — Add to cart does not trigger card navigation
Priority: High

| Step | Action | Expected Result |
|---|---|---|
| 1 | On Browse, click "Add to cart" on any card | Add-to-cart behavior fires (see PDP-009 for whether it shows confirmation) |
| 2 | Observe the URL and page content after the click | Still on Browse; no navigation to `/product/:slug` occurred |

Repeat for the compact card's "Add to cart" in the Assistant rail. Pass/Fail: clicking Add to cart never changes the route, on either card type.

### PDP-004 — Save does not trigger card navigation
Priority: High

Same structure as PDP-003, but click the Save control instead (text pill on the browse card, icon toggle on the compact card). Pass/Fail: clicking Save never changes the route, on either card type.

### PDP-005 — Keyboard access to card click-through
Priority: High

| Step | Action | Expected Result |
|---|---|---|
| 1 | Tab through the Browse grid from the page header | Focus lands on the card's click-through target (or the card itself if it's a native interactive element) with a visible focus-visible outline before reaching "Add to cart" or "Save" |
| 2 | Press Enter (or Space, if the target is a button/div with a button role) while the card target is focused | Navigates to that product's detail page, same as a mouse click |
| 3 | Continue tabbing past the card target | Focus moves next to "Add to cart", then "Save" — Tab order does not skip the click-through target or trap focus |

Pass/Fail: a keyboard-only user can reach and activate every card's navigation target, with focus visibly indicated at every stop, without ever needing a mouse.

---

## 2. Detail page content correctness

### PDP-006 — Field-by-field accuracy against the source product
Priority: High

Pick one verified product and one caution product (different categories) from the Browse grid. For each, open its detail page and check:

| Field | Expected |
|---|---|
| Product image | The product's actual `imageUrl`, not a placeholder graphic or a different category's stock photo |
| Image alt text | Real, descriptive alt text (e.g. product name / category), not empty, not "Product photo" placeholder text, not the filename |
| Badge | Verified (✓, sage) or Caution (⚠, mustard) matching the product's actual `status` — not always defaulting to Verified |
| Brand | Matches `Product.brand` exactly |
| Product name | Matches `Product.name` exactly, and is the page's single `<h1>` |
| Category | Matches `Product.category` exactly |
| Price | Matches `Product.price` exactly, formatted the same way as on the card (`$XX.XX`) |
| Note line | Matches `Product.note`; styled with caution treatment (mustard, 600 weight) when `status === 'caution'`, neutral otherwise |
| Description | Matches `Product.description`, the longer 1–3 sentence copy — not a repeat of the short note line |
| Tags | If shown, match `Product.tags` (label + kind), each tag's meaning stated in visible text, not color/dot alone |

Pass/Fail: every field above matches the source data exactly for both the verified and the caution product; the caution product visibly reads as caution, not verified.

### PDP-007 — Heading hierarchy
Priority: Medium

Inspect the DOM heading order on the detail page. Expected: a single `<h1>` (the product name), any subsequent headings (e.g. "Description," "Details") at `<h2>` with no skipped levels — consistent with the design.md rule that every page keeps a clean h1→h2 outline. Pass/Fail: no skipped heading levels, exactly one `<h1>`.

---

## 3. Actions on the detail page

### PDP-008 — Add to cart parity with Browse card
Priority: High

| Step | Action | Expected Result |
|---|---|---|
| 1 | Open a product's detail page | Page loads normally |
| 2 | Click "Add to cart" | Item is added to cart state (verify via any visible cart count/indicator, or via app state if no visible counter exists) |
| 3 | Observe whether any confirmation appears (checkmark, color shift, toast, or nothing) | Record exactly what happens |

This is a regression-sensitive test: CS-001 flagged that Add to cart gave no visible confirmation on Browse. This test must pass or fail based on what's actually observed on the detail page, not an assumption — write the finding as "confirmation present: yes/no, matches Browse: yes/no" rather than assuming it's still silent. Pass/Fail: Add to cart's confirmation behavior (present or absent) is identical between the Browse card and the detail page; flag as a defect if the detail page silently diverges from Browse in either direction.

### PDP-009 — Save toggles and persists within the session
Priority: High

| Step | Action | Expected Result |
|---|---|---|
| 1 | On a product's detail page, click "Save" (unsaved state) | Control switches to "Saved" state (text pill reads "Saved," or icon toggle fills per design.md's `.btn-icon` pressed state) |
| 2 | Navigate back to Browse (or elsewhere) and return to the same product's detail page | Save control still shows "Saved" — state persisted, not reset |
| 3 | Check the same product's card on Browse | Card's Save control also reflects "Saved" — state is shared, not local to the detail page only |

Pass/Fail: Save state is consistent across the detail page and card views within the same session; toggling off on the detail page un-saves it everywhere too.

---

## 4. Navigation out

### PDP-010 — Back to Browse control
Priority: Medium

| Step | Action | Expected Result |
|---|---|---|
| 1 | From Browse, apply a category filter and/or a search term, scroll partway down the grid, then click into a product's detail page | Detail page loads |
| 2 | Click the "back to Browse" control | Returns to `/` (Browse), not browser-back-only navigation |
| 3 | Check whether the prior category filter, search term, and scroll position are preserved | Record actual behavior |

This test should be run, not assumed — the design.md doesn't specify state preservation as in scope, so treat "state resets on return" as an acceptable finding, not automatically a defect, but document it either way. Pass/Fail: the back control returns the user to Browse without error; note separately whether filter/search/scroll state survived the round trip.

---

## 5. Edge cases

### PDP-011 — Invalid or nonexistent slug
Priority: High

| Step | Action | Expected Result |
|---|---|---|
| 1 | Manually enter a URL with a slug that doesn't exist in the catalog, e.g. `/product/not-a-real-product` | Page renders a plain-language not-found state ("We couldn't find that product" or similar) — no blank page, no unhandled error, no raw stack trace |
| 2 | Check for a way back to Browse from this state | A visible link/button returns to Browse |

Pass/Fail: an invalid slug never produces a blank screen or a raw JS error, and always offers a path back to Browse.

### PDP-012 — Direct deep link to a valid product
Priority: High

| Step | Action | Expected Result |
|---|---|---|
| 1 | Paste a valid `/product/:slug` URL directly into the browser address bar (fresh load, not navigated from Browse) | Page loads the correct product detail, same as arriving via a card click |

Pass/Fail: a fresh direct load of a valid product URL works without requiring a prior visit to Browse.

### PDP-013 — Loading state before data arrives
Priority: Medium

| Step | Action | Expected Result |
|---|---|---|
| 1 | Throttle network (or otherwise simulate a slow Supabase response) and load a `/product/:slug` URL | A visible loading state appears (matching the app's existing loading pattern, not a spinner-only pattern per design.md's "AI state patterns" if the detail page reuses that visual language) — not a blank white flash |
| 2 | Let the data resolve | Loading state is replaced by the actual product content, no layout jump or crash |

Pass/Fail: no blank flash and no crash while Supabase data is in flight; a real loading state is visible.

### PDP-014 — Supabase not configured
Priority: Low

With `app/.env` Supabase keys unset (per the fallback described in design.md's Data section), load a `/product/:slug` URL directly. Expected: the same plain-language "no project connected" message used elsewhere in the app, not a crash from `createClient()` being called without checking `isSupabaseConfigured`. Pass/Fail: no crash; consistent fallback messaging with Browse/Assistant pages.

---

## 6. Design-system conformance

### PDP-015 — Typography and color tokens
Priority: Medium

- Product name renders as Fraunces, weight 500–600, at an H1-appropriate size (not reusing the H3/20px card-name style verbatim — check it reads as a page title, not a card).
- Price uses `--clay-deep`.
- Badge follows icon+text, never color alone (✓ Verified on sage-wash, ⚠ Caution on mustard-wash).
- Focus-visible outlines appear on every interactive element on the page (back control, Add to cart, Save) — check by tabbing through, not just inspecting CSS.

Pass/Fail: all four checks above pass by direct inspection in the browser.

### PDP-016 — No hardcoded colors outside the token system
Priority: Medium — code-review check, not click-testable

Read the detail page's component and CSS files. Flag any hex/rgb color value that isn't one of the documented tokens in `docs/design.md`'s palette table. Pass/Fail: zero hardcoded colors found outside the token set; any hit is a defect regardless of whether it looks visually correct.

---

## Summary table template

| Test ID | Result | Notes |
|---|---|---|
| PDP-001 | | |
| PDP-002 | | |
| PDP-003 | | |
| PDP-004 | | |
| PDP-005 | | |
| PDP-006 | | |
| PDP-007 | | |
| PDP-008 | | |
| PDP-009 | | |
| PDP-010 | | |
| PDP-011 | | |
| PDP-012 | | |
| PDP-013 | | |
| PDP-014 | | |
| PDP-015 | | |
| PDP-016 | | |

---

## Known risks to watch

**Click-vs-button propagation.** The card is being made clickable as a whole while "Add to cart" and "Save" remain buttons inside it. This is the single most likely place for a regression: if the button's click handler doesn't stop propagation (or the card's navigation isn't scoped correctly), clicking Add to cart or Save will also fire navigation to the detail page. Test PDP-003 and PDP-004 on both card types, not just one, since the browse card and compact card may implement the click-through differently (the browse card's Save is a text button, the compact card's is an icon toggle, and they're different components with separate CSS files).

**Loading and not-found state choice.** Whatever the frontend agent chose for the loading state and the invalid-slug state hasn't been read by this test plan (no `ProductDetailPage` component exists in `app/src/pages` yet as of this writing). Once it's built, re-check PDP-011 and PDP-013 against the actual implementation rather than assuming it matches the "AI state patterns" language in design.md — the detail page's loading state may reuse the existing Browse/Assistant loading pattern, or it may be new and untested against the plain-language fallback rule in the Data section (no blank flash, no raw Supabase error surfaced to the user).
