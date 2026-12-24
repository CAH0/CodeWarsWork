SELECT order_id, customer, order_type
FROM orders
ORDER BY 
    -- First: customers with at least one 'S' order come first
    CASE WHEN customer IN (
        SELECT DISTINCT customer 
        FROM orders 
        WHERE order_type = 'S'
    ) THEN 0 ELSE 1 END,
    -- Second: alphabetical by customer
    customer,
    -- Third: 'S' orders before NULL orders (within same customer)
    CASE WHEN order_type = 'S' THEN 0 ELSE 1 END,
    -- Fourth: ascending by order_id
    order_id;
​
​