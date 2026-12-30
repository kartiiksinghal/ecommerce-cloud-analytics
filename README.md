# E-commerce analytics with BigQuery and Power BI

How much revenue comes from repeat buyers, and which products account for the most returns? This project uses 182,102 order items from the synthetic BigQuery dataset `bigquery-public-data.thelook_ecommerce` to explore sales, customer retention and fulfillment.

**Repeat buyers made up 12.16% of buyers and generated 22.51% of revenue.** The dashboard separates repeat purchasing over the full period from retention in the month after a first purchase.

![Executive overview with sales trends, order status and revenue rankings](screenshots/01_executive_overview.png)

[Business findings](docs/business_insights.md) · [Power BI report](powerbi/Ecommerce_Analytics.pbix) · [Data model](screenshots/05_data_model.png)

## Dashboard guide

| Page | Question |
| --- | --- |
| [Executive overview](screenshots/01_executive_overview.png) | How do revenue and gross profit change over time? |
| [Product and geography](screenshots/02_product_geography.png) | Which products, brands and countries contribute most to revenue? |
| [Customer analytics](screenshots/03_customer_analytics.png) | Which customer segments drive sales and how many buyers return the following month? |
| [Returns and logistics](screenshots/04_returns_logistics.png) | Where are return rates, merchandise values and delivery times highest? |

Open the PBIX in Power BI Desktop. Use the bottom tabs to switch pages and the Year and Country filters to explore the report. The figures below use all years and countries.

## Snapshot

| Metric | Value |
| --- | ---: |
| Revenue | $2,704,829.95 |
| Gross profit | $1,405,339.11 |
| Gross margin | 51.96% |
| Completed orders | 31,292 |
| Items sold | 45,631 |
| Unique buyers | 27,556 |
| Average order value | $86.44 |

Revenue includes a sale only when both the order and item have Complete status. Gross profit subtracts the inventory cost of those items. Order counts use distinct orders because one order can contain several items.

## Reproduce the analysis

1. Open the [SQL scripts](sql/) in BigQuery using GoogleSQL. Scripts 01–10 explore the schema and check identifiers, missing values, prices, dates and quantities.
2. Use scripts 11–18 for sales and geographic analysis, 19–22 for recency, frequency and monetary value (RFM), 23 for returns and cancellations, and 24 for retention.
3. Run the [master query](sql/25_powerbi_master_dataset.sql) to produce one row per order item. Export the complete result as `25_powerbi_master_dataset.csv`. To refresh the report, point the Sales query in Power Query to the local export.
4. Compare the refreshed totals with the [five aggregate exports](results/). The exports and report reflect a December 2026 snapshot. The public data and date-dependent calculations can change, so rerun related queries together when validating a new snapshot.
