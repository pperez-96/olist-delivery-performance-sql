-- =====================================================================
-- Proyecto : Puntualidad de entregas en e-commerce (Olist)
-- Fichero  : 00_create_tables.sql
-- Fase     : 2 — Carga de datos
-- Motor    : PostgreSQL 19
-- Requisito: base de datos `olist` creada con codificación UTF-8
-- =====================================================================
-- Objetivo:
--   Crear las 9 tablas del dataset con sus tipos de dato, claves
--   primarias y claves foráneas, y cargar los CSV de data/raw/.
--
-- Orden de creación (primero las tablas sin dependencias):
--   1. customers, sellers, products, product_category_name_translation,
--      geolocation
--   2. orders            (→ customers)
--   3. order_items       (→ orders, products, sellers)
--   4. order_payments    (→ orders)
--   5. order_reviews     (→ orders)
-- =====================================================================

-- (pendiente — fase 2)

DROP TABLE IF exists customers, sellers, products, category_translation, geolocation, orders, order_items, order_payments, order_reviews;

	
CREATE TABLE customers (
	customer_id	TEXT PRIMARY KEY,
	customer_unique_id	TEXT,
	customer_zip_code_prefix	TEXT,
	customer_city	TEXT,
	customer_state	TEXT
	);

CREATE TABLE sellers(
	seller_id	TEXT PRIMARY KEY,
	seller_zip_code_prefix	TEXT,
	seller_city	TEXT,
	seller_state	TEXT
	);	
	
	
CREATE TABLE products(
	product_id	TEXT PRIMARY KEY,
	product_category_name	TEXT,
	product_name_lenght	INTEGER,
	product_description_lenght	INTEGER,
	product_photos_qty	INTEGER,
	product_weight_g	INTEGER,
	product_length_cm	INTEGER,
	product_height_cm	INTEGER,
	product_width_cm	INTEGER
	);
	

CREATE TABLE category_translation(
	product_category_name	TEXT PRIMARY KEY,
	product_category_name_english	TEXT
	);
	

	
CREATE TABLE geolocation(
	geolocation_zip_code_prefix	TEXT,
	geolocation_lat	DOUBLE PRECISION,
	geolocation_lng	DOUBLE PRECISION,
	geolocation_city	TEXT,
	geolocation_state	TEXT
	);
	
CREATE TABLE orders	(
	order_id	TEXT PRIMARY KEY,
	customer_id	TEXT,
	order_status	TEXT,
	order_purchase_timestamp	TIMESTAMP,
	order_approved_at	TIMESTAMP,
	order_delivered_carrier_date	TIMESTAMP,
	order_delivered_customer_date	TIMESTAMP,
	order_estimated_delivery_date	TIMESTAMP
	);
	

CREATE TABLE order_items(
	order_id	TEXT,
	order_item_id	INTEGER,
	product_id	TEXT,	
	seller_id	TEXT,
	shipping_limit_date	TIMESTAMP,
	price	NUMERIC(10,2),
	freight_value	NUMERIC(10,2),
	PRIMARY KEY (order_id , order_item_id)
	);
	
	
CREATE TABLE order_payments(
	order_id	TEXT,
	payment_sequential	INTEGER,
	payment_type	TEXT,
	payment_installments	INTEGER,
	payment_value	NUMERIC(10,2),
	PRIMARY KEY (order_id , payment_sequential)
	);

	
CREATE TABLE order_reviews(
	review_id	TEXT,
	order_id	TEXT,
	review_score	INTEGER,
	review_comment_title	TEXT,
	review_comment_message	TEXT,
	review_creation_date	TIMESTAMP,
	review_answer_timestamp		TIMESTAMP
	);
	

	
	
COPY customers
FROM 'C:/Users/Public/olist/olist_customers_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY sellers
FROM 'C:/Users/Public/olist/olist_sellers_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY products
FROM 'C:/Users/Public/olist/olist_products_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY category_translation
FROM 'C:/Users/Public/olist/product_category_name_translation.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY geolocation
FROM 'C:/Users/Public/olist/olist_geolocation_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY orders
FROM 'C:/Users/Public/olist/olist_orders_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY order_items
FROM 'C:/Users/Public/olist/olist_order_items_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY order_payments
FROM 'C:/Users/Public/olist/olist_order_payments_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY order_reviews
FROM 'C:/Users/Public/olist/olist_order_reviews_dataset.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

	
	
	

	
	




























	
	