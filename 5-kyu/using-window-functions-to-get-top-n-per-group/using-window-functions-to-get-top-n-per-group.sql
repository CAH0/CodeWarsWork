SELECT
    c.id       AS category_id,
    c.category AS category,
    p.title    AS title,
    p.views    AS views,
    p.id       AS post_id
FROM categories c
LEFT JOIN (
    SELECT
        id,
        category_id,
        title,
        views,
        ROW_NUMBER() OVER (
            PARTITION BY category_id
            ORDER BY views DESC, id ASC
        ) AS rn
    FROM posts
) p
    ON p.category_id = c.id
   AND p.rn <= 2
ORDER BY
    c.category ASC,
    p.views DESC,
    p.id ASC;