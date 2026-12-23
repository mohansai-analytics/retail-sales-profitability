# Retail reporting guide

## Data flow

```mermaid
flowchart LR
 A[US agency series] --> B[Typed observations]
 B --> C[PostgreSQL indicators]
 B --> D[Review workbook]
 E[Simulated events] --> F[Operating SQL view]
 E --> G[Monthly case table]
 G --> H[Operations workbook]
 B --> I[Public model table]
 G --> J[Company model table]
```

## Definitions and controls

One sales record per store, month and receipt. SKU identifies the item. Category groups products. Units include returns. List and cost are unit values in INR. Discount percentage applies to list value. Net sales equal discounted value of units kept. Profit subtracts their cost. Margin divides summed profit by net sales. Return rate divides returned units by sold units. The US benchmark instead uses after-tax income divided by revenue.

| Dataset | Fields and units |
|---|---|
| Events.csv | month, store, receipt, sku, category, units, list_inr, discount_pct, returned, cost_inr, net_inr, profit_inr |
| Monthly.csv | Month, Store, Gross INR, Discount INR, Returns INR, Net INR, Profit INR |
| Public observations | Period start, FRED series identifier and reported value in [source units](Sources.md) |
| Performance | One row per period. Lettered columns follow the source dictionary. The indicator uses its documented formula. |

The first three event fields form the unique key. This simulation represents 2024–25 and is independent of the published US series. Review is a benchmark workbook. Its Operations sheet holds an independent copy of the company snapshot. The operating dashboard uses Monthly and includes Events for traceability. Dashboard B3 selects a group and D3 selects a year. The public dashboard uses H5 for trend length. Pivot displays average period values within each year. Ignore totals across unrelated measures.

## Reproduce

1. From the project root, run `python Documentation/rebuild.py` in a working copy. It validates public dates, values, coverage and unique series keys before writing the cleaned CSVs.
2. Use [database instructions](../Database/README.md) for scripts 01 through 04. With psql connected to mis_3 at the project root, run `\i SQL_Queries/05_Company.sql` once. It imports the independent simulation and creates case_results. Compare its fields in order with Monthly.csv. Result suffixes count SQL statements, excluding client import directives. Header-only exception files indicate no offending rows.
3. For an independent Excel Power Query import, paste [Import.pq](../Synthetic/Import.pq) into a blank query in Advanced Editor. Invoke it with the full local path to Synthetic/Events.csv. Keep the result separate from the snapshot. It trims text, sets fixed types and rejects missing fields or duplicate keys.
4. Open [Sales.pbip](../PowerBI/Sales.pbip) with the entire adjacent model and report directories. The model embeds frozen data. Updating a CSV will not update the embedded snapshots, Excel summaries or reports automatically.

## Verification

PostgreSQL 16.2 reproduced all 11 CSV results, comparing rows independent of sort order. The operating view matched 192 group-month rows from 26,578 events. All 104 public indicators matched the cleaned table. The review sheet and both embedded Power BI tables matched their respective inputs. All 12 default operating dashboard months matched Monthly.csv. Static report checks covered page boundaries and field references on three pages. The two model tables are intentionally independent.

The spreadsheet images and PDFs are fixed previews. No Power BI screenshots or PBIX files were produced. Desktop rendering, refresh, DAX, VBA and native Excel interactions have not been tested. The original ZIP retains the earlier workbook and query definitions.
