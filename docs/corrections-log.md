# Corrections log

## 10 December 2026

### Analysis & Design, 43 pages

| Where | Originally said | Now says | Why |
| --- | --- | --- | --- |
| p. 1, cover description | 21,671 customers | 21,671 ordering customers out of 25,000 | 21,671 is the count of distinct customers in the orders, not the size of the registered customer table. |
| pp. 8, 19, source and model counts | Ten files, 395,000 rows in total; no separate total for the modeled tables | 670,107 across the ten CSVs; 671,207 across the twelve base and lookup tables, excluding the derived customer dimension; inventory is largest at 259,752 | The CSV counts sum to 670,107. The calendar adds 1,096 rows and payment lookup adds 4. These totals do not count the derived customer dimension. |
| pp. 26, 28, sentiment | The report screenshot shows 59.63% positive; the prose did not identify its denominator | The original screenshot still shows 59.63% positive among 31,668 customer-sentiment pairs; among 50,000 responses, 70.23% are positive, 19.79% neutral and 9.98% negative | The report donut counts customers by sentiment; a customer who gave different sentiments can contribute to multiple groups. The response percentage has a different denominator. |
| p. 33, damage | Sum of `damaged_stock` = 129,772; the report and extract values match at display precision | The column sums to -129,772; the report displays a positive magnitude; two measures reverse the sign in different ways | The positive number is a display value, not the sign of the stored column. The 50.00% rate uses the magnitude divided by 259,530 received. |
| pp. 20, 35, relationships | Nine relationships, all verified before they were created; 11 relationships, 0 orphans | Both counts remain as written, each marked not verified against the model file | The source reports two different counts. The model-file relationship count is not established by this comparison. |

The existing `calender_table` spelling note on p. 8 was preserved unchanged.

To settle the two relationship counts, open the original Power BI model in Desktop and inspect its relationships, separating active from inactive relationships and checking the calendar links. The model file is not in this repository.

### Open items

| Where | Status |
| --- | --- |
| `docs/case-study.pdf`, pp. 1, 2, 4 and 8 | Open. The case-study PDF still needs to be regenerated with the corrected ordering-customer count and feedback denominators. |
| Power BI Overview and Customers sentiment donuts | Open. Both visuals are still bound to `[Total Customers]` by sentiment. If the report is meant to show the response mix instead, both would need to use `[c_Feedback Count]`. No report binding was changed. |
