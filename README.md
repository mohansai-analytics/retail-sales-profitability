# Retail contribution

In 2026 Q3, net margin reached 5.00%, compared with 4.92% a year earlier. This US benchmark is separate from the synthetic operating case in INR.

![Excel dashboard](Excel.png)

## Management question

After-tax income divided by revenue measures corporate net margin. Dollar changes can reflect both prices and volume. A quarter is the shortest published period. Check whether operating cost or tax expense drove the change before altering store pricing.

## Operating case

West2 in 2025-10 recorded the lowest store margin (%) at 24.75. Ties show the first occurrence. Each receipt contains one SKU. Same-month returns reverse both discounted sales and original cost. Profit excludes store overhead. Compare stores using the retained-unit margin.


## Downloads

[Project ZIP](Retail_MIS.zip) · [Benchmark workbook](Review.xlsx) · [Management PDF](Management.pdf) · [File list and SHA-256 checksums](SHA256SUMS.txt)

Extract the ZIP before opening the files. The file list uses paths inside the archive. It includes the original public extracts, cleaned tables, SQL scripts and exported results. The Synthetic folder holds a separate simulated case. Public and simulated records are never joined.

[Simulated operations workbook](Operations.xlsx)

![Simulated operations dashboard](Operations.png)

Power BI sources are provided as PBIP projects inside the ZIP. Power BI Desktop testing and PBIX export remain outstanding. The images above show spreadsheet dashboards.

# Retail corporate profitability

US Census Bureau via FRED, Federal Reserve Bank of St. Louis. Retrieved 23 December 2026. Public domain, citation requested. The CSV files in Raw_Data retain the downloaded bytes. Unadjusted quarterly results for US retail corporations. Data can be revised.

* a = [Revenue](https://fred.stlouisfed.org/series/QFR101RETUSNO), USD million. [CSV](https://fred.stlouisfed.org/graph/fredgraph.csv?id=QFR101RETUSNO)
* b = [After-tax income](https://fred.stlouisfed.org/series/QFR115RETUSNO), USD million. [CSV](https://fred.stlouisfed.org/graph/fredgraph.csv?id=QFR115RETUSNO)

One observation per period start and series. The series table defines units and labels. The performance table pivots observations by exact period. The indicator is b/a. Raw files are independent of the synthetic operating example.
