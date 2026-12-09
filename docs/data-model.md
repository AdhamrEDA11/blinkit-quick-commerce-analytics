# Data model

Two views of the same project: the twelve tables as they sit in SQL Server, and the model as it is
related in Power BI. Both are transcribed from the project screenshots:
[`screenshots/09-sql-server-diagram.png`](../screenshots/09-sql-server-diagram.png) and
[`screenshots/08-powerbi-data-model.png`](../screenshots/08-powerbi-data-model.png).

## SQL Server: `blinkit_depi`

### `orders`
One row per order.

| Column | Notes |
| --- | --- |
| `order_id` | primary key |
| `customer_id` | joins to the customer table |
| `order_date`, `order_time` | when the order was placed |
| `promised_delivery_date`, `promised_delivery_time` | what the customer was told |
| `actual_delivery_time` | when it arrived |
| `delivery_status` | on time, slightly delayed, significantly delayed |
| `order_total` | order value |
| `payment_method` | Wallet, UPI, Card, Cash |
| `delivery_partner_id`, `store_id` | who delivered it, from which store |

### `order_items`
One row per product line on an order: `order_id`, `product_id`, `quantity`, `unit_price`,
`total_price`.

### `customers_name&address`
`customer_id` (primary key), `customer_name`, `email`, `phone`, `address`, `area`, `pincode`,
`registration_date`, `customer_segment`, `total_orders`, `avg_order_value`.

### `customers`
Customer feedback. `feedback_id` (primary key), `order_id`, `customer_id`, `rating`,
`feedback_text`, `feedback_category`, `sentiment`.

### `products`
`product_id` (primary key), `product_name`, `category`, `brand`, `price`, `mrp`,
`margin_percentage`, `shelf_life_days`.

### `blinkit_inventory`
Daily stock per product: `product_id`, `date`, `stock_received`, `damaged_stock`.

### `blinkit_delivery_performance`
Per order: `order_id`, `delivery_partner_id`, `promised_time`, `actual_time`,
`delivery_time_minutes`, `distance_km`, `delivery_status`, `reasons_if_delayed`.

### `marketing_performance`
Per campaign: `campaign_id` (primary key), `campaign_name`, `date`, `target_audience`, `channel`,
`impressions`, `clicks`, `conversions`, `spend`, `revenue_generated`, `roas`.

### `calendar_table`
`Date`, `year`, `MonthNo`, `MonthName`, `DayNo`, `DayName`, `Quarter`, `Month Start`, `Year Month`,
`IsWeekend`.

### `payment_method`
Lookup built in T-SQL: `paymentMethod` (primary key), `img`, `totalorder`. See
[`sql/01_lookup_tables_and_checks.sql`](../sql/01_lookup_tables_and_checks.sql).

### `Category_Icons`
Lookup: `category` (primary key), `img`.

### `Rating_Icon`
Lookup: `Rating` (primary key), `Emoji`, `Star`.

### Relationships shown in the SQL Server diagram

- `order_items` to `orders` on `order_id`, and to `products` on `product_id`.
- `orders` to `blinkit_delivery_performance` and to the feedback table on `order_id`.
- `orders` to `customers_name&address` on `customer_id`.
- `orders` to `payment_method` on `payment_method`.
- `products` to `blinkit_inventory` on `product_id`, and to `Category_Icons` on `category`.
- The feedback table to `Rating_Icon` on `rating`.
- `marketing_performance` to `calendar_table` on `date`.

The table boxes in that diagram scroll, so a few columns are not visible in the screenshot; the
column lists above are what the boxes show.

## Power BI model

SQL Server holds twelve tables. The Power BI model is built on them and adds a customer dimension
of its own, `dim_customers`, plus two calculated columns on `orders`.

- **`orders`** is the fact: `order_id`, `customer_id`, `order_date`, `order_time`, `order_total`,
  `payment_method`, `delivery_partner_id`, `delivery_status`, `store_id`, `promised_delivery_date`,
  `promised_delivery_time`, `actual_delivery_date`, `actual_delivery_time`, plus the calculated
  **Order Hour**, **Order Value Band** and **Order Value Band Sort**.
- **`dim_customers`** is a customer dimension: `customer_id`, `customer_type`, `first_order_date`,
  `last_order_date`, `lifetime_value`, `total_orders`.
- **`order_items`**, **`products`**, **`customers_name&address`**, **`blinkit_inventory`**,
  **`blinkit_delivery_performance`**, **`marketing_performance`**, **`calendar_table`**,
  **`customers`** (feedback), **`payment_method`**, **`Category_Icons`** and **`Rating_Icon`** are
  the dimensions and lookups.

`products` carries `min_stock_level` and `max_stock_level` in the Power BI model, and
`customers_name&address` carries `avg_order_value`, which is what lets the product page show stock
levels and the customer page show spend per customer without a second measure.
