/* 1. List the rewards that cost 300 points or fewer, cheapest first. */
SELECT name
FROM rewards
WHERE points_cost < 301
ORDER BY points_cost ASC;

/* 2. How many loyalty accounts were created in November 2026? */
SELECT COUNT(*)
FROM loyalty_accounts
WHERE date_created > '2025-12-31' AND date_created < '2027-01-01';

/* 3. Leeds Eats is adding a new reward: *Free garlic bread*, costing 150 points, for bronze members and above. Add it. */
INSERT INTO rewards(name, points_cost, tier_required)
VALUES('Free garlic bread', 150, 'bronze');
