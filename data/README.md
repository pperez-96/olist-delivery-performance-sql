# Datos

Los ficheros CSV **no se incluyen en el repositorio** (unos 130 MB descomprimidos). Para reproducir el análisis:

1. Descarga el dataset desde Kaggle (hace falta una cuenta gratuita):
   https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
2. Descomprime los 9 ficheros CSV dentro de esta carpeta, en `data/raw/`.

| Fichero | Contenido |
|---|---|
| `olist_orders_dataset.csv` | Pedidos: estado y fechas (compra, aprobación, entrega al transportista, entrega al cliente, fecha estimada) |
| `olist_order_items_dataset.csv` | Líneas de pedido: producto, vendedor, precio, flete y fecha límite de envío |
| `olist_customers_dataset.csv` | Clientes: código postal, ciudad y estado |
| `olist_sellers_dataset.csv` | Vendedores: código postal, ciudad y estado |
| `olist_order_reviews_dataset.csv` | Reseñas: puntuación (1–5) y comentarios |
| `olist_order_payments_dataset.csv` | Pagos: método, cuotas e importe |
| `olist_products_dataset.csv` | Productos: categoría, dimensiones y peso |
| `olist_geolocation_dataset.csv` | Códigos postales con latitud y longitud |
| `product_category_name_translation.csv` | Traducción de categorías (portugués → inglés) |

**Fuente:** Olist, *Brazilian E-Commerce Public Dataset by Olist*, Kaggle.
**Licencia:** [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) (uso no comercial, citando la fuente).
