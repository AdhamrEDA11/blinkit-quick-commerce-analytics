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

### Case study, 9 pages

| Where | Originally said | Now says | Why |
| --- | --- | --- | --- |
| pp. 1, 2, 4, 6 and 8, customer counts | 21,671 customers, with segment counts and shares that did not use the same denominator | 21,671 ordering customers out of 25,000 registered; segment shares use the ordering base | The 3,329 registered customers who did not order are not in the ordering segments. The four segment counts add to 21,671. |
| pp. 4 and 8, sentiment | 59.63% positive described as a share of feedback responses | 59.63% positive among 31,668 customer-sentiment pairs; among 50,000 responses the shares are 70.23% positive, 19.79% neutral and 9.98% negative | The donut counts customers by sentiment. The case study explains the two denominators; no dashboard binding changed. |
| pp. 2, 5 and 8, delay | Nearly three in ten or 14.88K late, without the exact total | 14,884 of 50,000 deliveries labelled late (29.77%); the reason breakdown includes on-time rows | 9,893 slightly delayed plus 4,991 significantly delayed equals 14,884. The reason field is blank for 19,199 of all deliveries, not 19,199 late deliveries. |
| pp. 3 and 8, source totals | Twelve tables without a combined row count; damaged stock shown only as a positive magnitude | 671,207 rows across twelve base and lookup tables; 129,772 damaged, stored as -129,772 | The total excludes the derived customer dimension, and the stored sign is distinct from the report's display. |

Case-study PDF regenerated from the document template and replaced in the same commit as this entry. The original nine-page edition is available in Git history.

### Open items

| Where | Status |
| --- | --- |
| Power BI Overview and Customers sentiment donuts | Open. Both visuals are still bound to `[Total Customers]` by sentiment. If the report is meant to show the response mix instead, both would need to use `[c_Feedback Count]`. No report binding was changed. |
