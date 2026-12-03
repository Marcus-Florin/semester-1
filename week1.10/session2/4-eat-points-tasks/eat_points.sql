-- 1. List the rewards that cost 300 points or fewer, cheapest first.

SELECT name, points_cost
FROM rewards
WHERE points_cost < 301
ORDER BY points_cost ASC;

-- 2. How many loyalty accounts were created in November 2026?

SELECT COUNT(*)
AS number_accounts_nov_2026
FROM loyalty_accounts
WHERE date_created LIKE '2026-10%';

-- 3. Leeds Eats is adding a new reward: *Free garlic bread*, costing 150 points, for bronze members and above. Add it.

INSERT INTO rewards (name, points_cost, tier_required)
VALUES ('free garlic bread', 150, 'bronze');

SELECT *
FROM rewards
WHERE name = 'free garlic bread';