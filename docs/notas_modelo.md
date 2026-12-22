| Fichero | Tabla en SQL | Una fila es… | Clave primaria | Apunta a (clave foránea) |
|---|---|---|---|---|
| `olist_orders_dataset` | `orders` | un pedido | `order_id` | `customer_id` → `customers` |
| `olist_order_items_dataset` | `order_items` | una línea de pedido (un producto dentro de un pedido) | `order_id` + `order_item_id` | `order_id` → `orders`; `product_id` → `products`; `seller_id` → `sellers` |
| `olist_order_payments_dataset` | `order_payments` | un pago de un pedido | `order_id` + `payment_sequential` | `order_id` → `orders` |
| `olist_order_reviews_dataset` | `order_reviews` | una reseña de un pedido | ⚠️ duda: `review_id` | `order_id` → `orders` |
| `olist_customers_dataset` | `customers` | un cliente en un pedido concreto | `customer_id` | `customer_zip_code_prefix` → `geolocation` (lógica, sin FK) |
| `olist_sellers_dataset` | `sellers` | un vendedor | `seller_id` | `seller_zip_code_prefix` → `geolocation` (lógica, sin FK) |
| `olist_products_dataset` | `products` | un producto del catálogo | `product_id` | `product_category_name` → `category_translation` (⚠️ comprobar) |
| `product_category_name_translation` | `category_translation` | una categoría (nombre en portugués e inglés) | `product_category_name` | — |
| `olist_geolocation_dataset` | `geolocation` | una coordenada de un prefijo de código postal | ninguna (el prefijo se repite) | — |