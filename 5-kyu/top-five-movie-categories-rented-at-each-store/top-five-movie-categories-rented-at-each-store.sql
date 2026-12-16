WITH category_rentals AS (
    SELECT 
        i.store_id,
        c.name AS category,
        COUNT(r.rental_id) AS num_rentals
    FROM store s
    JOIN inventory i ON s.store_id = i.store_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    JOIN film_category fc ON i.film_id = fc.film_id
    JOIN category c ON fc.category_id = c.category_id
    GROUP BY i.store_id, c.name
),
ranked_categories AS (
    SELECT 
        store_id,
        category,
        num_rentals,
        ROW_NUMBER() OVER (
            PARTITION BY store_id 
            ORDER BY num_rentals DESC, category ASC
        ) AS rn
    FROM category_rentals
)
SELECT 
    store_id,
    category,
    num_rentals
FROM ranked_categories
WHERE rn <= 5
ORDER BY store_id ASC, num_rentals DESC, category ASC;