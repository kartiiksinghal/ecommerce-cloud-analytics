# Business findings

These results describe synthetic transactions. The suggested actions are tests a retail team could run. No campaign outcomes were measured.

## Who should receive a second-purchase offer?

Of 27,556 buyers, 3,352 placed multiple completed orders. These repeat buyers generated $608,883.88 across three segments, or 22.51% of revenue. The largest repeat segment was already at risk, with 2,078 buyers and $373,888.90 in historical purchases.

A separate group of 1,066 new high-value buyers spent an average of $199.91 on their first order. Test a follow-up recommendation with this group and compare second-order rates and gross profit per buyer against a randomly selected control group.

[Customer segment results](../results/22_customer_segment_performance.csv)

## Why is next-month retention lower than the repeat rate?

The 12.16% repeat rate counts buyers with another completed order at any later point in the snapshot, including within the same month. Month 1 retention asks a narrower question. Of 24,546 buyers with a full following calendar month available, 217 bought again during that month, or 0.88%.

A January buyer who next purchased in March counts as a repeat buyer but misses February retention. The overall retention figure divides total retained buyers by total eligible buyers, so small cohorts do not receive the same weight as large ones.

[Monthly cohort results](../results/24_customer_retention_analysis.csv)

## Which category should the returns team investigate first?

| Category | Returned items | Return rate | Returned value |
| --- | ---: | ---: | ---: |
| Suits | 126 | 34.24% | $14,539.07 |
| Outerwear & Coats | 969 | 29.78% | $142,997.81 |
| Jeans | 1,236 | 27.92% | $122,730.07 |

Suits had the highest return rate. Outerwear & Coats accounted for nearly ten times as much returned merchandise value. Prioritize outerwear for a review of high-value returns and investigate suits separately for recurring fit or product-description issues. The data does not identify why buyers returned items.

The item return rate was 28.38% (18,081 returned out of 63,712 completed or returned items). The cancellation rate was 15.00% (27,309 cancelled out of all 182,102 items). The denominators differ, so the two rates cannot be added. Returned value represents merchandise at sale price and does not measure net loss.

[Returns and cancellations](../results/23_returns_cancellation_analysis.csv) · [Category sales](../results/15_product_category_analysis.csv)
