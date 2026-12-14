CREATE EXTENSION tablefunc;
​
SELECT * FROM CROSSTAB(
    $$
    SELECT p.name, d.detail, COUNT(*)
    FROM products p
    JOIN details d ON p.id = d.product_id
    GROUP BY p.name, d.detail
    ORDER BY p.name, d.detail
    $$
) AS ct(
    name text,
    bad bigint,
    good bigint,
    ok bigint
);