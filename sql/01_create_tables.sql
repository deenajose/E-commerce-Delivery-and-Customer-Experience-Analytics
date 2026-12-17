-- Olist project: create the raw tables (column order matches the CSV files)

CREATE TABLE orders (              -- olist_orders_dataset.csv
    order_id TEXT, customer_id TEXT, order_status TEXT,
    order_purchase_timestamp TIMESTAMP, order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP, order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);

CREATE TABLE order_items (         -- olist_order_items_dataset.csv
    order_id TEXT, order_item_id INT, product_id TEXT, seller_id TEXT,
    shipping_limit_date TIMESTAMP, price NUMERIC, freight_value NUMERIC
);

CREATE TABLE reviews (             -- olist_order_reviews_dataset.csv
    review_id TEXT, order_id TEXT, review_score INT,
    review_comment_title TEXT, review_comment_message TEXT,
    review_creation_date TIMESTAMP, review_answer_timestamp TIMESTAMP
);

CREATE TABLE customers (           -- olist_customers_dataset.csv
    customer_id TEXT, customer_unique_id TEXT, customer_zip_code_prefix TEXT,
    customer_city TEXT, customer_state TEXT
);

CREATE TABLE sellers (             -- olist_sellers_dataset.csv
    seller_id TEXT, seller_zip_code_prefix TEXT, seller_city TEXT, seller_state TEXT
);

CREATE TABLE products (            -- olist_products_dataset.csv
    product_id TEXT, product_category_name TEXT,
    product_name_lenght INT, product_description_lenght INT,  -- "lenght" is spelled this way in the data
    product_photos_qty INT, product_weight_g INT,
    product_length_cm INT, product_height_cm INT, product_width_cm INT
);

CREATE TABLE payments (            -- olist_order_payments_dataset.csv
    order_id TEXT, payment_sequential INT, payment_type TEXT,
    payment_installments INT, payment_value NUMERIC
);

CREATE TABLE category_translation ( -- product_category_name_translation.csv
    product_category_name TEXT, product_category_name_english TEXT
);
