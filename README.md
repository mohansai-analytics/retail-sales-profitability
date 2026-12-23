# Retail contribution

In 2026 Q3, net margin reached 5.00%, compared with 4.92% a year earlier. This US benchmark is separate from the synthetic operating case in INR.

![Excel dashboard](Excel.png)

## Management question

After-tax income divided by revenue measures corporate net margin. Dollar changes can reflect both prices and volume. A quarter is the shortest published period. Check whether operating cost or tax expense drove the change before altering store pricing.

## Operating case

West2 in 2025-10 recorded the lowest store margin (%) at 24.75. Ties show the first occurrence. Each receipt contains one SKU. Same-month returns reverse both discounted sales and original cost. Profit excludes store overhead. Compare stores using the retained-unit margin.

[Operating dashboard](Operations.xlsx) · [Benchmark workbook](Review.xlsx) · [Management report](Management.pdf) · [Operating PDF](Business_Analysis/Operations.pdf)

![Simulated operating dashboard](Operations.png)

## Explore the files

| Work area | Direct links |
|---|---|
| Public benchmark | [Original data](Raw_Data) · [Cleaned tables](Cleaned_Data) · [Sources and licensing](Documentation/Sources.md) |
| Simulated operations | [Events](Synthetic/Events.csv) · [Monthly summary](Synthetic/Monthly.csv) · [Power Query](Synthetic/Import.pq) |
| PostgreSQL | [Schema and imports](Database) · [Analysis and checks](SQL_Queries) · [Executed results](Query_Results) |
| Evidence | [Quality checks](Data_Quality_Report/Checks.md) · [Management findings](Business_Analysis/Review.md) · [Architecture, KPIs, dictionary and reproduction](Documentation/Guide.md) |
| Power BI | [Source project](PowerBI) · [Measures](PowerBI/Measures.md) · [Model](PowerBI/Sales.SemanticModel/model.bim) |

Select the reporting group in B3 and year in D3 of Operations. The US data and simulated Indian operations use separate calculations. The screenshots show Excel. Power BI Desktop testing, DAX execution and PBIX export remain outstanding.

Use Code → Download ZIP to obtain the current repository, including the complete PBIP folder. The [original backup](Retail_MIS.zip) and [archive hashes](SHA256SUMS.txt) preserve the previous snapshot. [Current checksums](Current_SHA256.txt) cover the live deliverables excluding the checksum file and publication automation.
