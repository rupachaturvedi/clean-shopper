-- ============================================================================
-- Clean Shopper — Seed data
-- ============================================================================
-- Fake but realistic catalog for the demo build. Ingredient-safety claims
-- (status/note/tags) are hand-authored for this stage — NOT the result of
-- live research. See design.md's "Data" section before treating this as a
-- template for real verification behavior. `brand` and `description` are
-- likewise hand-authored: brand is pulled from the existing "Brand Name +
-- descriptor" naming convention, and description is a fuller product
-- description for the detail page (what it is, how you'd use it), separate
-- from the short ingredient-safety `note` shown on cards.
--
-- One representative, freely-licensed Unsplash photo per category (not a
-- unique photo per SKU) — see design.md for photographer credit.
-- ============================================================================

insert into public.products (slug, name, category, price, status, note, tags, image_url, brand, description) values

-- Dish Soap
('meadow-root-dish-soap', 'Meadow & Root Dish Soap', 'Dish Soap', 8.50, 'verified',
 'Unscented, plant-based surfactants',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Unscented","kind":"neutral"},{"label":"Plant-based","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1570555142359-665ec5d492dd?auto=format&fit=crop&w=800&q=80',
 'Meadow & Root',
 'A gentle everyday dish soap that cuts through grease without leaving a heavy scent behind. Works well for anyone doing dishes by hand who wants something they can use morning and night without a headache from the smell.'),

('willow-well-lemon-dish-soap', 'Willow & Well Lemon Dish Soap', 'Dish Soap', 9.00, 'verified',
 'Citrus essential oil, biodegradable formula',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Citrus","kind":"neutral"},{"label":"Biodegradable","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1570555142359-665ec5d492dd?auto=format&fit=crop&w=800&q=80',
 'Willow & Well',
 'A brighter, citrus-forward dish soap for people who want the sink to smell like something while they clean up. The formula breaks down easily once it goes down the drain, which matters if you are also trying to be mindful about what leaves your kitchen.'),

('cedar-hollow-concentrated-dish-soap', 'Cedar Hollow Concentrated Dish Soap', 'Dish Soap', 10.50, 'caution',
 'Contains a synthetic fragrance',
 '[{"label":"Synthetic fragrance","kind":"caution"},{"label":"Concentrated","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1570555142359-665ec5d492dd?auto=format&fit=crop&w=800&q=80',
 'Cedar Hollow',
 'A concentrated formula, so a small squeeze goes further than a typical bottle. If fragrance is something you are actively avoiding, worth reading the label closely before this one goes in your cart.'),

('little-sprout-baby-safe-dish-soap', 'Little Sprout Baby-Safe Dish Soap', 'Dish Soap', 11.00, 'verified',
 'Fragrance-free, tested for sensitive skin',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Fragrance-free","kind":"neutral"},{"label":"Sensitive skin","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1570555142359-665ec5d492dd?auto=format&fit=crop&w=800&q=80',
 'Little Sprout',
 'Made with bottles and baby dishes in mind, so it skips fragrance and the usual harsher additives. A reasonable pick if you are choosing dish soap for a household with a new baby or sensitive skin.'),

('river-stone-grease-cutting-dish-soap', 'River Stone Grease-Cutting Dish Soap', 'Dish Soap', 7.75, 'caution',
 'Contains an optical brightener',
 '[{"label":"Optical brightener","kind":"caution"},{"label":"Grease-cutting","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1570555142359-665ec5d492dd?auto=format&fit=crop&w=800&q=80',
 'River Stone',
 'Built for heavier cookware and baked-on grease, so it works harder than a general-purpose dish soap on pots and pans. It gets that extra cleaning power from an additive some households prefer to skip, which is worth knowing before you buy.'),

('honest-harvest-dish-soap-bar', 'Honest Harvest Dish Soap Bar', 'Dish Soap', 6.25, 'verified',
 'Zero plastic, coconut-derived surfactants',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Zero plastic","kind":"neutral"},{"label":"Coconut-derived","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1570555142359-665ec5d492dd?auto=format&fit=crop&w=800&q=80',
 'Honest Harvest',
 'A bar instead of a bottle, for anyone trying to cut down on plastic in the kitchen. Lathers up with a wet sponge just like a liquid soap would, and lasts a good while with normal daily use.'),

-- All-Purpose (includes glass & surface cleaners)
('bright-clean-all-purpose', 'Bright Clean All-Purpose Cleaner', 'All-Purpose', 9.25, 'verified',
 'Citrus, plant-based',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Citrus","kind":"neutral"},{"label":"Plant-based","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1550963295-019d8a8a61c5?auto=format&fit=crop&w=800&q=80',
 'Bright Clean',
 'A straightforward everyday spray for counters, appliances, and most sealed surfaces around the house. Good option to keep under the sink as the one bottle you reach for without thinking too hard about it.'),

('fern-flint-multi-surface-spray', 'Fern & Flint Multi-Surface Spray', 'All-Purpose', 10.00, 'verified',
 'Thyme oil, EPA Safer Choice certified',
 '[{"label":"EPA Safer Choice","kind":"verified"},{"label":"Thyme oil","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1550963295-019d8a8a61c5?auto=format&fit=crop&w=800&q=80',
 'Fern & Flint',
 'An herbal-scented spray that works across kitchen and bathroom surfaces, so you are not juggling a separate bottle for each room. The thyme oil scent fades quickly rather than lingering.'),

('quiet-grove-all-purpose-cleaner', 'Quiet Grove All-Purpose Cleaner', 'All-Purpose', 8.75, 'caution',
 'Contains a fragrance additive you''re avoiding',
 '[{"label":"Fragrance additive you''re avoiding","kind":"caution"},{"label":"Multi-surface","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1550963295-019d8a8a61c5?auto=format&fit=crop&w=800&q=80',
 'Quiet Grove',
 'A general multi-surface cleaner meant for quick wipe-downs across the kitchen and bath. It carries one of the fragrance ingredients on your avoid list, so this is flagged here rather than left for you to spot on your own.'),

('clover-fields-kitchen-bath-spray', 'Clover Fields Kitchen & Bath Spray', 'All-Purpose', 9.50, 'verified',
 'Vinegar-based, no dyes',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Vinegar-based","kind":"neutral"},{"label":"No dyes","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1550963295-019d8a8a61c5?auto=format&fit=crop&w=800&q=80',
 'Clover Fields',
 'A vinegar-based spray for kitchen counters and bathroom fixtures, with no added dyes to leave streaks or residue. Simple ingredient list if that is what you are looking for in an everyday cleaner.'),

('amber-root-heavy-duty-cleaner', 'Amber Root Heavy-Duty Cleaner', 'All-Purpose', 12.00, 'caution',
 'Contains a preservative on some avoid lists',
 '[{"label":"Preservative flagged","kind":"caution"},{"label":"Heavy-duty","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1550963295-019d8a8a61c5?auto=format&fit=crop&w=800&q=80',
 'Amber Root',
 'A stronger formula meant for tougher jobs like stovetop grime or bathroom soap scum, rather than light daily wiping. It uses a preservative that shows up on some ingredient watchlists, so check that against your own preferences first.'),

('clearwater-glass-cleaner', 'Clearwater Glass Cleaner', 'All-Purpose', 6.75, 'verified',
 'Ammonia-free',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Ammonia-free","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1550963295-019d8a8a61c5?auto=format&fit=crop&w=800&q=80',
 'Clearwater',
 'A streak-free glass and mirror cleaner without the sharp ammonia smell most glass sprays carry. Easy on the eyes and the lungs if you are cleaning windows in a smaller, less-ventilated space.'),

('fern-flint-tile-grout-cleaner', 'Fern & Flint Tile & Grout Cleaner', 'All-Purpose', 9.90, 'verified',
 'Citric acid based',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Citric acid","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1550963295-019d8a8a61c5?auto=format&fit=crop&w=800&q=80',
 'Fern & Flint',
 'Formulated for tile and grout specifically, using citric acid to lift buildup that a general-purpose spray tends to leave behind. Best used on sealed tile rather than natural stone.'),

-- Laundry
('home-root-laundry-detergent', 'Home & Root Laundry Detergent', 'Laundry', 14.00, 'caution',
 'Contains a fragrance additive you''re avoiding',
 '[{"label":"Fragrance additive you''re avoiding","kind":"caution"},{"label":"30 loads","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1696546761269-a8f9d2b80512?auto=format&fit=crop&w=800&q=80',
 'Home & Root',
 'A standard liquid detergent sized for about a month of regular laundry. It includes one of the fragrance ingredients you are avoiding, so it is worth a second look before it goes in your cart.'),

('stillwater-free-clear-detergent', 'Stillwater Free & Clear Detergent', 'Laundry', 15.50, 'verified',
 'No dyes, no fragrance',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"No dyes","kind":"neutral"},{"label":"No fragrance","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1696546761269-a8f9d2b80512?auto=format&fit=crop&w=800&q=80',
 'Stillwater',
 'A no-frills detergent with nothing added for scent or color, which makes it a common recommendation for sensitive skin or fragrance-free households. Works in standard and high-efficiency washers.'),

('linen-leaf-laundry-powder', 'Linen & Leaf Laundry Powder', 'Laundry', 13.25, 'verified',
 'Plant-based enzymes, compostable box',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Plant-based enzymes","kind":"neutral"},{"label":"Compostable box","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1696546761269-a8f9d2b80512?auto=format&fit=crop&w=800&q=80',
 'Linen & Leaf',
 'A powder detergent for households that prefer scooping over pouring, packaged in a box that breaks down rather than a plastic jug. The enzyme blend handles everyday stains without needing a separate stain treatment first.'),

('palmetto-clean-delicates-wash', 'Palmetto Clean Delicates Wash', 'Laundry', 11.00, 'caution',
 'Contains a synthetic musk',
 '[{"label":"Synthetic musk","kind":"caution"},{"label":"For delicates","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1696546761269-a8f9d2b80512?auto=format&fit=crop&w=800&q=80',
 'Palmetto Clean',
 'A gentler wash meant for hand-washables and delicate fabrics that cannot take a regular detergent cycle. The scent comes from a synthetic musk, so it is not a fragrance-free option if that matters to you.'),

('meadow-root-stain-stick', 'Meadow & Root Stain Stick', 'Laundry', 6.50, 'verified',
 'Enzyme-based, unscented',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Enzyme-based","kind":"neutral"},{"label":"Unscented","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1696546761269-a8f9d2b80512?auto=format&fit=crop&w=800&q=80',
 'Meadow & Root',
 'A pre-treat stick for spot stains before a load goes in the wash, small enough to keep by the hamper. Unscented, so it will not fight with whatever detergent you are already using.'),

-- Personal Care
('sundrop-hand-soap', 'Sundrop Hand Soap', 'Personal Care', 7.00, 'verified',
 'Unscented, refillable',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Refillable","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1648203174420-aa0cc956ae45?auto=format&fit=crop&w=800&q=80',
 'Sundrop',
 'A basic liquid hand soap for the kitchen or bathroom sink, sold with a refill option so you are not tossing the pump bottle every time. No added scent, which makes it an easy default for a shared household.'),

('willow-well-body-wash', 'Willow & Well Body Wash', 'Personal Care', 12.50, 'verified',
 'Oat-derived, fragrance-free',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Oat-derived","kind":"neutral"},{"label":"Fragrance-free","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1648203174420-aa0cc956ae45?auto=format&fit=crop&w=800&q=80',
 'Willow & Well',
 'A body wash built around oat-derived ingredients that tend to sit well with dry or reactive skin. Leaves out fragrance entirely rather than trying to mask it.'),

('cedar-hollow-shampoo-bar', 'Cedar Hollow Shampoo Bar', 'Personal Care', 9.75, 'caution',
 'Contains a synthetic fragrance',
 '[{"label":"Synthetic fragrance","kind":"caution"},{"label":"Bar format","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1648203174420-aa0cc956ae45?auto=format&fit=crop&w=800&q=80',
 'Cedar Hollow',
 'A bar shampoo that skips the plastic bottle and lasts through a good number of washes. The scent is a synthetic fragrance rather than an essential oil blend, worth knowing if you are trying to avoid that category.'),

('little-sprout-kids-bubble-bath', 'Little Sprout Kids Bubble Bath', 'Personal Care', 8.25, 'verified',
 'Tear-free, plant-derived',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"Tear-free","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1648203174420-aa0cc956ae45?auto=format&fit=crop&w=800&q=80',
 'Little Sprout',
 'A tear-free bubble bath made for kids, using plant-derived cleansers instead of the harsher foaming agents some bubble baths rely on. A little goes a long way under running water.'),

('honest-harvest-deodorant', 'Honest Harvest Deodorant', 'Personal Care', 10.00, 'caution',
 'Contains an ingredient flagged on some watchlists',
 '[{"label":"Flagged ingredient","kind":"caution"},{"label":"Aluminum-free","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1648203174420-aa0cc956ae45?auto=format&fit=crop&w=800&q=80',
 'Honest Harvest',
 'An aluminum-free deodorant for anyone who has already moved away from antiperspirants and is looking at what is left in the ingredient list. One ingredient here shows up on some watchlists, so it is flagged rather than treated as a clean default.'),

-- Floor Care
('pine-pearl-floor-cleaner', 'Pine & Pearl Floor Cleaner', 'Floor Care', 11.50, 'caution',
 'Contains a synthetic fragrance',
 '[{"label":"Synthetic fragrance","kind":"caution"},{"label":"For sealed hardwood","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1759846866217-e627e4478f82?auto=format&fit=crop&w=800&q=80',
 'Pine & Pearl',
 'A mop-and-bucket floor cleaner made for sealed hardwood, not raw or unfinished wood. The pine scent comes from a synthetic fragrance rather than actual pine oil.'),

('river-stone-hardwood-floor-polish', 'River Stone Hardwood Floor Polish', 'Floor Care', 16.00, 'verified',
 'Plant-based wax, no VOCs',
 '[{"label":"EWG Verified","kind":"verified"},{"label":"No VOCs","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1759846866217-e627e4478f82?auto=format&fit=crop&w=800&q=80',
 'River Stone',
 'A plant-based wax polish for restoring shine to hardwood floors that have gone dull, without the strong fumes a lot of floor polishes leave in the room. Fine to use in a space you will be back in shortly after.'),

('quiet-grove-wood-soap', 'Quiet Grove Wood Soap', 'Floor Care', 13.50, 'caution',
 'Contains a petroleum-derived solvent',
 '[{"label":"Petroleum-derived solvent","kind":"caution"},{"label":"For wood","kind":"neutral"}]',
 'https://images.unsplash.com/photo-1759846866217-e627e4478f82?auto=format&fit=crop&w=800&q=80',
 'Quiet Grove',
 'A wood-specific cleaning soap meant for routine floor care rather than deep restoration. It relies on a petroleum-derived solvent to cut through buildup, which is the tradeoff for its cleaning strength.');
