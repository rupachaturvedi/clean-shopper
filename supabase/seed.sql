-- ============================================================================
-- Clean Shopper — Seed data
-- ============================================================================
-- Fake but realistic catalog for the demo build. Ingredient-safety claims
-- (status/note/tags) are hand-authored for this stage — NOT the result of
-- live research. See design.md's "Data" section before treating this as a
-- template for real verification behavior.
--
-- One representative, freely-licensed Unsplash photo per category (not a
-- unique photo per SKU) — see design.md for photographer credit.
-- ============================================================================

insert into public.products (slug, name, category, price, status, note, tags, image_url) values

-- Dish Soap
('meadow-root-dish-soap', 'Meadow & Root Dish Soap', 'Dish Soap', 8.50, 'verified',
 'Unscented, plant-based surfactants',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Unscented","kind":"neutral"},{"label":"Plant-based","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1570555142359-665ec5d492dd?auto=format&fit=crop&w=800&q=80'),

('willow-well-lemon-dish-soap', 'Willow & Well Lemon Dish Soap', 'Dish Soap', 9.00, 'verified',
 'Citrus essential oil, biodegradable formula',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Citrus","kind":"neutral"},{"label":"Biodegradable","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1570555142359-665ec5d492dd?auto=format&fit=crop&w=800&q=80'),

('cedar-hollow-concentrated-dish-soap', 'Cedar Hollow Concentrated Dish Soap', 'Dish Soap', 10.50, 'caution',
 'Contains a synthetic fragrance',
 '[{"label":"Synthetic fragrance","kind":"caution"},{"label":"Concentrated","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1570555142359-665ec5d492dd?auto=format&fit=crop&w=800&q=80'),

('little-sprout-baby-safe-dish-soap', 'Little Sprout Baby-Safe Dish Soap', 'Dish Soap', 11.00, 'verified',
 'Fragrance-free, tested for sensitive skin',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Fragrance-free","kind":"neutral"},{"label":"Sensitive skin","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1570555142359-665ec5d492dd?auto=format&fit=crop&w=800&q=80'),

('river-stone-grease-cutting-dish-soap', 'River Stone Grease-Cutting Dish Soap', 'Dish Soap', 7.75, 'caution',
 'Contains an optical brightener',
 '[{"label":"Optical brightener","kind":"caution"},{"label":"Grease-cutting","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1570555142359-665ec5d492dd?auto=format&fit=crop&w=800&q=80'),

('honest-harvest-dish-soap-bar', 'Honest Harvest Dish Soap Bar', 'Dish Soap', 6.25, 'verified',
 'Zero plastic, coconut-derived surfactants',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Zero plastic","kind":"neutral"},{"label":"Coconut-derived","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1570555142359-665ec5d492dd?auto=format&fit=crop&w=800&q=80'),

-- All-Purpose (includes glass & surface cleaners)
('bright-clean-all-purpose', 'Bright Clean All-Purpose Cleaner', 'All-Purpose', 9.25, 'verified',
 'Citrus, plant-based',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Citrus","kind":"neutral"},{"label":"Plant-based","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1550963295-019d8a8a61c5?auto=format&fit=crop&w=800&q=80'),

('fern-flint-multi-surface-spray', 'Fern & Flint Multi-Surface Spray', 'All-Purpose', 10.00, 'verified',
 'Thyme oil, EPA Safer Choice certified',
 '[{"label":"EPA Safer Choice","kind":"verified"},{"label":"Thyme oil","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1550963295-019d8a8a61c5?auto=format&fit=crop&w=800&q=80'),

('quiet-grove-all-purpose-cleaner', 'Quiet Grove All-Purpose Cleaner', 'All-Purpose', 8.75, 'caution',
 'Contains a fragrance additive you''re avoiding',
 '[{"label":"Fragrance additive you''re avoiding","kind":"caution"},{"label":"Multi-surface","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1550963295-019d8a8a61c5?auto=format&fit=crop&w=800&q=80'),

('clover-fields-kitchen-bath-spray', 'Clover Fields Kitchen & Bath Spray', 'All-Purpose', 9.50, 'verified',
 'Vinegar-based, no dyes',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Vinegar-based","kind":"neutral"},{"label":"No dyes","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1550963295-019d8a8a61c5?auto=format&fit=crop&w=800&q=80'),

('amber-root-heavy-duty-cleaner', 'Amber Root Heavy-Duty Cleaner', 'All-Purpose', 12.00, 'caution',
 'Contains a preservative on some avoid lists',
 '[{"label":"Preservative flagged","kind":"caution"},{"label":"Heavy-duty","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1550963295-019d8a8a61c5?auto=format&fit=crop&w=800&q=80'),

('clearwater-glass-cleaner', 'Clearwater Glass Cleaner', 'All-Purpose', 6.75, 'verified',
 'Ammonia-free',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Ammonia-free","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1550963295-019d8a8a61c5?auto=format&fit=crop&w=800&q=80'),

('fern-flint-tile-grout-cleaner', 'Fern & Flint Tile & Grout Cleaner', 'All-Purpose', 9.90, 'verified',
 'Citric acid based',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Citric acid","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1550963295-019d8a8a61c5?auto=format&fit=crop&w=800&q=80'),

-- Laundry
('home-root-laundry-detergent', 'Home & Root Laundry Detergent', 'Laundry', 14.00, 'caution',
 'Contains a fragrance additive you''re avoiding',
 '[{"label":"Fragrance additive you''re avoiding","kind":"caution"},{"label":"30 loads","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1696546761269-a8f9d2b80512?auto=format&fit=crop&w=800&q=80'),

('stillwater-free-clear-detergent', 'Stillwater Free & Clear Detergent', 'Laundry', 15.50, 'verified',
 'No dyes, no fragrance',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"No dyes","kind":"neutral"},{"label":"No fragrance","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1696546761269-a8f9d2b80512?auto=format&fit=crop&w=800&q=80'),

('linen-leaf-laundry-powder', 'Linen & Leaf Laundry Powder', 'Laundry', 13.25, 'verified',
 'Plant-based enzymes, compostable box',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Plant-based enzymes","kind":"neutral"},{"label":"Compostable box","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1696546761269-a8f9d2b80512?auto=format&fit=crop&w=800&q=80'),

('palmetto-clean-delicates-wash', 'Palmetto Clean Delicates Wash', 'Laundry', 11.00, 'caution',
 'Contains a synthetic musk',
 '[{"label":"Synthetic musk","kind":"caution"},{"label":"For delicates","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1696546761269-a8f9d2b80512?auto=format&fit=crop&w=800&q=80'),

('meadow-root-stain-stick', 'Meadow & Root Stain Stick', 'Laundry', 6.50, 'verified',
 'Enzyme-based, unscented',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Enzyme-based","kind":"neutral"},{"label":"Unscented","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1696546761269-a8f9d2b80512?auto=format&fit=crop&w=800&q=80'),

-- Personal Care
('sundrop-hand-soap', 'Sundrop Hand Soap', 'Personal Care', 7.00, 'verified',
 'Unscented, refillable',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Refillable","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1648203174420-aa0cc956ae45?auto=format&fit=crop&w=800&q=80'),

('willow-well-body-wash', 'Willow & Well Body Wash', 'Personal Care', 12.50, 'verified',
 'Oat-derived, fragrance-free',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Oat-derived","kind":"neutral"},{"label":"Fragrance-free","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1648203174420-aa0cc956ae45?auto=format&fit=crop&w=800&q=80'),

('cedar-hollow-shampoo-bar', 'Cedar Hollow Shampoo Bar', 'Personal Care', 9.75, 'caution',
 'Contains a synthetic fragrance',
 '[{"label":"Synthetic fragrance","kind":"caution"},{"label":"Bar format","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1648203174420-aa0cc956ae45?auto=format&fit=crop&w=800&q=80'),

('little-sprout-kids-bubble-bath', 'Little Sprout Kids Bubble Bath', 'Personal Care', 8.25, 'verified',
 'Tear-free, plant-derived',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Tear-free","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1648203174420-aa0cc956ae45?auto=format&fit=crop&w=800&q=80'),

('honest-harvest-deodorant', 'Honest Harvest Deodorant', 'Personal Care', 10.00, 'caution',
 'Contains an ingredient flagged on some watchlists',
 '[{"label":"Flagged ingredient","kind":"caution"},{"label":"Aluminum-free","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1648203174420-aa0cc956ae45?auto=format&fit=crop&w=800&q=80'),

-- Floor Care
('pine-pearl-floor-cleaner', 'Pine & Pearl Floor Cleaner', 'Floor Care', 11.50, 'caution',
 'Contains a synthetic fragrance',
 '[{"label":"Synthetic fragrance","kind":"caution"},{"label":"For sealed hardwood","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1759846866217-e627e4478f82?auto=format&fit=crop&w=800&q=80'),

('river-stone-hardwood-floor-polish', 'River Stone Hardwood Floor Polish', 'Floor Care', 16.00, 'verified',
 'Plant-based wax, no VOCs',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"No VOCs","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1759846866217-e627e4478f82?auto=format&fit=crop&w=800&q=80'),

('quiet-grove-wood-soap', 'Quiet Grove Wood Soap', 'Floor Care', 13.50, 'caution',
 'Contains a petroleum-derived solvent',
 '[{"label":"Petroleum-derived solvent","kind":"caution"},{"label":"For wood","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1759846866217-e627e4478f82?auto=format&fit=crop&w=800&q=80');
