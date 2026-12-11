[![The cover of the Blinkit Analysis & Design document](images/00-analysis-and-design.png)](docs/analysis-and-design.pdf)

**[Read the Analysis & Design document (PDF)](docs/analysis-and-design.pdf)** · 43 pages, with the analysis, the design of every page, and how each figure was validated

# Blinkit - quick-commerce analytics in SQL Server and Power BI

Orders, customers, products, deliveries, stock and marketing for a grocery quick-commerce
operation, cleaned and modelled in SQL Server and reported as seven content pages plus a landing
page in Power BI, covering 2023 to 2025.

[![The cover of the Blinkit case study](images/00-cover.png)](docs/case-study.pdf)

**[Read the case study (PDF)](docs/case-study.pdf)** · 9 pages, with the model, the numbers and the limits

| | |
| --- | --- |
| **Question** | How is the operation actually performing: what sells, who buys, what arrives late, how much stock is lost, and which marketing pays back? |
| **Data** | A 12-table SQL Server database (`blinkit_depi`): 50,000 orders, 21,671 customers, 237 products, 1 January 2023 to 31 December 2025 |
| **Model** | Fact and dimension tables with a calendar table and SQL-built lookup tables, related in Power BI |
| **Report** | Seven content pages plus a landing page: overview, orders, customers, products, delivery, inventory, marketing |
| **Answer** | 232.27M revenue at a 4,645 average order value; 29.8% of deliveries arrive late; orders are spread almost evenly across four payment methods and marketing spend across four channels |

![The landing page of the eight-page Power BI report.](screenshots/01-overview.png)

*The landing page of the eight-page Power BI report.*

**Dashboard PDF:** [`dashboard/Blinkit-Dashboard.pdf`](dashboard/Blinkit-Dashboard.pdf) · Static PDF of the 8-page Power BI report, exported 11 December 2026, with the date filter the report carries.

**The question.** How much revenue came in, which customers stopped buying, how many deliveries ran late, how much stock was written off, and which campaign actually paid for itself?

**What it found.**
- 232.27M revenue from 50,000 orders, an average order value of 4,645.36, spread almost evenly across four payment methods, so no single one carries the business.
- 29.8% of deliveries arrive late, and the inactive customer segment holds 12,708 orders, which makes it the clearest target for reactivation.

**Running it.** One working T-SQL script is in `sql/`, transcribed from the screenshot beside it. The Power BI file and the full set of cleaning scripts stayed with the project database, so the report is not re-runnable from here; the README says exactly what is missing.

## At a glance

| Revenue | Orders | Customers | On-time deliveries | Customer retention | Average rating |
| --- | --- | --- | --- | --- | --- |
| 232,268,094 | 50,000 | 21,671 | 70.23% | 68.38% | 4.05 |

Money is quoted as the report displays it. The report formats money with a dollar sign; nothing in
the project material records the underlying currency, so no currency is asserted here.

## The question

A quick-commerce grocery business runs on a short promise: groceries at the door in minutes. Six
kinds of data decide whether that promise holds - orders, customers, products, deliveries, stock
and marketing - and in the source system each sat in its own raw table with its own formats. That
makes simple questions hard to answer: how much revenue came in, which customers stopped buying,
how many deliveries ran late, how much stock was written off, and which campaign actually paid for
itself.

The job was to clean that data once, model it so every table joins consistently, and build a
report a manager can read in a few minutes.

## The data

One SQL Server database, `blinkit_depi`, twelve tables:

| Table | Holds |
| --- | --- |
| `orders` | One row per order: order and promised delivery date and time, actual delivery time, delivery status, order total, payment method, delivery partner, store |
| `order_items` | Line items: order, product, quantity, unit price, line total |
| `customers_name&address` | Customer name, email, phone, address, area, pincode, registration date, segment, total orders, average order value |
| `customers` | Customer feedback: one row per feedback, with rating, feedback text, feedback category and sentiment, linked to the order and customer |
| `products` | Product name, category, brand, price, MRP, margin percentage, shelf life |
| `blinkit_inventory` | Daily stock received and damaged stock per product |
| `blinkit_delivery_performance` | Per order: delivery partner, promised and actual time, delivery minutes, distance, delivery status, reason if delayed |
| `marketing_performance` | Per campaign: channel, target audience, date, impressions, clicks, conversions, spend, revenue generated, ROAS |
| `calendar_table` | Date, year, month number and name, day number and name, quarter, month start, year-month, weekend flag |
| `payment_method` | Lookup built in T-SQL: distinct payment method, order count, icon |
| `Category_Icons` | Lookup: category, icon |
| `Rating_Icon` | Lookup: rating, emoji, star image |

Column-level detail and the relationships drawn in SQL Server and in Power BI are in
[`docs/data-model.md`](docs/data-model.md).

## From raw tables to a model

1. **Clean and standardise in SQL Server.** Types, formats and labels were fixed in T-SQL before
   anything reached the reporting layer, so every table joins on the same keys and the report never
   has to patch a value.
2. **Build the lookup tables in T-SQL.** `payment_method` is created, filled from the distinct
   payment methods in `orders` with an order count per method, then given an icon per method;
   `Category_Icons` and `Rating_Icon` do the same job for categories and ratings, which is how the
   report shows images next to a category or a rating instead of plain text.
3. **Add a calendar table** for time intelligence: date, year, month, quarter, month start,
   year-month key and weekend flag, so every date column in the model filters the same way.
4. **Model the facts and dimensions.** `orders` is the order fact with `order_items` at line level,
   and a customer dimension built in the Power BI model, `dim_customers`, carries customer type,
   first and last order date, lifetime value and total orders. Products and delivery performance
   sit at order and line level; inventory is keyed by product and date, and marketing by campaign
   date. Two calculated columns on `orders`,
   Order Hour and Order Value Band (with a sort column), let the report group orders by hour of day
   and by order-value band.
5. **Report in Power BI.** Seven content pages behind a landing page with navigation, one KPI-card
   layout and one visual style across all of them.

The SQL Server diagram is [`screenshots/09-sql-server-diagram.png`](screenshots/09-sql-server-diagram.png);
the same model in Power BI is [`screenshots/08-powerbi-data-model.png`](screenshots/08-powerbi-data-model.png).

## The report

![The overview page of the Blinkit Power BI report](screenshots/01-overview.png)

| Page | Question it answers |
| --- | --- |
| [Overview](screenshots/01-overview.png) | Revenue, orders, customers and delivery status at a glance |
| [Orders](screenshots/02-orders.png) | Payment mix, order-value bands and demand by hour of day |
| [Customers](screenshots/03-customers.png) | Retention, segments, feedback and sentiment |
| [Products](screenshots/04-products.png) | Category mix, top products, pricing and margin |
| [Delivery](screenshots/05-delivery.png) | On-time rate, delays, distance and delivery operations detail |
| [Inventory](screenshots/06-inventory.png) | Stock received, damaged stock and category breakdown |
| [Marketing](screenshots/07-marketing.png) | Spend, conversions, channel ROI and campaign detail |

Every figure on those pages, with the page it appears on, is listed in
[`docs/report-metrics.md`](docs/report-metrics.md).

## Findings

- **232.27M revenue from 50,000 orders**, an average order value of 4,645.36. Orders are spread
  almost evenly across four payment methods - Wallet 25.35%, UPI 25.05%, Card 24.83%, Cash 24.77% -
  so no single payment method carries the business.
- **29.8% of deliveries arrive late.** 70.23% are on time, 19.79% slightly delayed and 9.98%
  significantly delayed: 14.88K orders delayed, against an average delivery delay of 4.37 minutes
  over an average distance of 2.75 km.
- **The customer base splits into four near-equal segments** - 5,316 Premium, 5,406 New, 5,471
  Regular and 5,478 Inactive customers - at a 68.38% retention rate. The inactive segment holds
  12,708 orders, which makes it the clearest target for reactivation.
- **237 products at a 29.62% average margin**, 449,854 units sold. Stock received was 259,530
  against 129,772 damaged. That is a 50% damage rate, which is not credible as a real operation: the
  Products page splits damaged against received at 33.33% to 66.67%, a different denominator, and the
  extract behaves like generated data. Read it as a property of the generated extract, not as an
  operational finding.
- **Marketing is evenly spread and evenly efficient**: 741.1K spend, 7M impressions, 2M clicks,
  544K conversions (31.51%), with channel ROI between 298.91% on Email and 303.18% on SMS.

## What is in this repository

```
README.md                             this file
images/00-analysis-and-design.png     the cover of the Analysis & Design document
images/00-cover.png                   the cover of the case study
screenshots/                          the seven report pages, the landing page, the Power BI model,
                                      the SQL Server diagram and a working T-SQL script
docs/analysis-and-design.pdf          the Analysis & Design document, 43 pages
docs/case-study.pdf                   the written case study, 9 pages
docs/data-model.md                    the twelve SQL Server tables and the Power BI model
docs/report-metrics.md                every figure in the report and the page it appears on
sql/01_lookup_tables_and_checks.sql   one working T-SQL script, transcribed from the screenshot,
                                      its last line taken from the partially visible one
```

The Power BI file (.pbix) is not published, and the raw source tables are not redistributed. The
full set of cleaning scripts stayed with the project database: the script in `sql/` is the working
script captured in [`screenshots/10-tsql-script.png`](screenshots/10-tsql-script.png), transcribed
into a file so it can be read as text. The window in that screenshot ends part-way down the last
line of the final statement, so that line is transcribed from the part of it that is visible and the
statement ends there; the rest of the script is complete.

---

Code in this repository is [MIT licensed](LICENSE). The written documents and images are © 2026 Adham Reda.
