-- Blinkit quick-commerce project: T-SQL working script
--
-- Transcribed from screenshots/10-tsql-script.png, a capture of this script in SQL Server
-- Management Studio, running against the blinkit_depi database. It is reproduced as it appears
-- there, formatting included. The window in the screenshot ends part-way down the last line of the
-- final statement: that line is transcribed from the part of it that is visible, and the statement
-- ends at it. Nothing else in the script is missing.
--
-- What it does, in order:
--   1. Counts the rows in order_items.
--   2. Counts order items per product category, joining order_items to products.
--   3. Builds the payment_method lookup: one row per distinct payment method in orders, with the
--      number of orders that used it.
--   4. Attaches an icon to each payment method, which is what the report uses to draw the payment
--      method cards instead of plain text.
--   5. Spot-checks the new lookup and the delivery performance table.
--   6. Counts orders per store. Its last line, the group by, is the one the window cuts off.

use [blinkit_depi]

select count(*) from [dbo].[order_items]

select p.category as category, Count(o.order_id)as count_or
from [dbo].[order_items] as o
inner join [dbo].[products] as p  on o.product_id=p.product_id
group by p.category
order by count_or desc;

create table payment_method (
paymentMethod nvarchar(50) PRIMARY KEY not null,
img nvarchar(500) ,
totalorder int

)

insert into payment_method ( paymentMethod, totalorder)
select Distinct[payment_method] , count(*) from [dbo].[orders]
Group by [payment_method]

UPDATE [dbo].[payment_method] SET img = 'https://cdn-icons-png.flaticon.com/512/2467/2467913.png' WHERE paymentMethod = 'Card';
UPDATE [dbo].[payment_method] SET img = 'https://cdn-icons-png.flaticon.com/128/639/639365.png' WHERE paymentMethod = 'Cash';
UPDATE [dbo].[payment_method] SET img = 'https://cdn-icons-png.flaticon.com/128/16487/16487426.png' WHERE paymentMethod = 'UPI';
UPDATE [dbo].[payment_method] SET img = 'https://cdn-icons-png.flaticon.com/128/15424/15424856.png' WHERE paymentMethod = 'Wallet';

select *from [dbo].[payment_method]

select *from [dbo].[blinkit_delivery_performance]

select  store_id as stor_id,Count(*)as con
from [dbo].[orders]
group by store_id;
