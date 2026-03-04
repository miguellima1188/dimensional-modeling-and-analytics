SELECT 
    p.product_category_name,  -- Acessório (Dimensão)
    v.seller_state,           -- Acessório (Dimensão)
    SUM(i.price) AS receita   -- O Evento (Fato)
FROM olist_order_items_dataset AS i
-- Conectamos a Fato com a Dimensão Produto
JOIN olist_products_dataset AS p ON i.product_id = p.product_id
-- Conectamos a Fato com a Dimensão Vendedor
JOIN olist_sellers_dataset AS v ON i.seller_id = v.seller_id
GROUP BY p.product_category_name, v.seller_state
ORDER BY receita DESC;