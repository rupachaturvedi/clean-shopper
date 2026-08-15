# Clean Shopper

Clean Shopper is an AI-powered agent that helps users discover home and pantry products that are clean, non-toxic, and environmentally friendly. It's the demo project for the Claude Code for Designers (CCD) course.

## Read docs/design.md before any visual or design work

Before writing, editing, or reviewing any screen, component, or styled markup in this project, read [design.md](docs/design.md). It documents the established color tokens, typography, spacing, components, and AI state patterns — "Reassuring, warm, unhurried, even when it's checking your labels."

Every color pairing in that document has been checked against WCAG AA. Reuse its tokens rather than introducing new ones; if a new component needs a color or pattern that isn't there, add it to docs/design.md once it's settled rather than letting it live only in one file.

Per the global accessibility-check rule, run that skill on any new visual output before presenting it — docs/design.md already tells you which token pairs are safe and which borders (`--sand-line-strong` vs `--sand-line`) are load-bearing for contrast.

## Data comes from Supabase, not static files

Product data lives in a real Supabase database (`app/src/data/products.ts`'s `useProducts()` hook), not a hardcoded array. See docs/design.md's "Data" section for what's real (photography, schema) vs. hand-authored placeholder (ingredient-safety claims — no live research yet). `app/.env` needs a real Supabase project's URL/anon key to connect; without it the app shows a plain-language error, not a crash — don't remove that fallback.
