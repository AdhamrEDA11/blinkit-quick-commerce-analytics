# Report metrics

Every figure below is read from the report screenshots in [`screenshots/`](../screenshots). All
pages share the same date filter, 1 January 2023 to 31 December 2025.

## Overview - `01-overview.png`

| Card | Value |
| --- | --- |
| Total Orders | 50.00K |
| Total Revenue | 232M |
| Total Customer | 21.67K |
| Avg Delivery Delay (min) | 4.37 |
| Delivery Status: On Time | 70.23% (163M) |
| Delivery Status: Slightly Delayed | 19.79% (46M) |
| Delivery Status: Significantly Delayed | 9.98% (23M) |
| Feedback sentiment (the card is titled "Total Customers by sentiment") | Positive 59.63%, Neutral 25.97%, Negative 14.4%. The counts behind those shares, 18.88K / 8.22K / 4.56K, add up to 31.66K against 21,671 customers, so the card counts feedback responses, not distinct customers |
| Orders by month name (all three years combined) | 3,985 to 4,354 per month |

## Orders - `02-orders.png`

| Card | Value |
| --- | --- |
| Total Orders | 50.00K |
| Avg Order Value | 4.65K |
| On-Time Orders % | 70.23% |
| Avg Delivery Delay (min) | 4.37 |
| Payment by orders: Wallet | 25.35% (12,674) |
| Payment by orders: UPI | 25.05% (12,525) |
| Payment by orders: Card | 24.83% (12,416) |
| Payment by orders: Cash | 24.77% (12,385) |
| Orders by hours | 2.0K to 2.3K per hour |
| Order Performance Summary, total row | 449,854 units, 232,268,094 revenue, 4,645.36 average order value, 2.8% growth, 70.23% on time |
| Category volume (visual titled "Orders by category") | Baby Care 28K, Instant & Frozen Food 28K, Cold Drinks & Juices 25K, Fruits & Vegetables 23K, Pet Care 23K. These add up to more than the 50,000 orders, so the visual counts order lines or units rather than distinct orders |

## Customers - `03-customers.png`

| Card | Value |
| --- | --- |
| Total Customers | 21.67K |
| New Customers | 6.85K |
| Returning Customers | 14.82K |
| Customer Retention % | 68.38% |
| Total Revenue | 232M |
| Avg Customer Rating | 4.05 |
| Customer Type (shares as the card shows them) | Premium 24.63%, New 25.03%, Regular 25.11%, Inactive 25.23% |
| Segments table: Inactive | 5,478 customers, 12,708 orders, 58,539,882 spend, 4,606.54 average order value, 68.78% segment retention |
| Feedback by sentiment (card titled "Customers by sentiment") | Positive 18.88K (59.63%), Neutral 8.22K (25.97%), Negative 4.56K (14.4%) |
| Segments table, total row | 21,671 customers, 50,000 orders, 232,268,094 spend, 4,645.36 average order value, 68.38% retention |

## Products - `04-products.png`

| Card | Value |
| --- | --- |
| Total Products | 237 |
| Total Revenue | 232M |
| Units Sold | 450K |
| Avg Selling Price | 516.06 |
| Avg Margin % | 29.62 |
| Damaged Stock | 130K |
| Stock damaged vs received | 33.33% damaged, 66.67% received. This pie splits damaged against received; the Inventory page's 50.00% damage rate is damaged divided by received |

## Delivery - `05-delivery.png`

| Card | Value |
| --- | --- |
| Total Deliveries | 50.00K |
| On Time Delivery % | 70.23% |
| Delayed Deliveries | 14.88K |
| Avg Distance (km) | 2.75 |
| Avg Customer Rating | 4.05 |
| Avg Delivery Delay (min) | 4.37 |
| Reasons if delayed | Traffic 31K, blank 19K, which together cover all 50,000 deliveries |

## Inventory - `06-inventory.png`

| Card | Value |
| --- | --- |
| Total Revenue | 232M |
| Total Stock Received | 260K (259,530 in the detail table) |
| Damaged Stock | 130K (129,772) |
| Net Stock | 129.76K (129,758) |
| Damage Rate % | 50.00% |

## Marketing - `07-marketing.png`

| Card | Value |
| --- | --- |
| Total Spend | 741.1K |
| Total Impressions | 7M |
| Total Clicks | 2M |
| Total Conversions | 544K |
| Conversion Rate % | 31.51% |
| Spend by channel | App 192,584.7 (25.99%), Email 184,336.9 (24.87%), SMS 183,011.3 (24.70%), Social Media 181,143.8 (24.44%) |
| ROI by channel | SMS 303.18%, Social Media 301.86%, App 301.06%, Email 298.91% |

## Figures that are not on a report page

The report does not display table row counts, and no row count for the database or its tables is
reproduced anywhere in this repository. The project description gives a figure of around 250K rows
across the twelve tables; it is not repeated here because it cannot be checked against the report.
