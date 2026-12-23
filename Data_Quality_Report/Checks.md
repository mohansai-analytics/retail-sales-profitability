# Public series reconciliation

208 original observations, 0 duplicated keys, 0 missing, 0 invalid, 0 removed and 208 accepted. No source amounts needed correction. Converted ISO dates and numeric text to typed values, mapped series codes to business labels and matched exact dates. All 104 quarterly periods contain all 2 series. A wide row groups related measures for one date, explaining the lower period count. Duplicate conflicts, malformed dates, nonfinite values or unmatched groups fail the build.

## Synthetic operations

PostgreSQL accepted 26,578 keyed events. All 192 company groups reconciled for the 5 aggregate fields in 05_Company.sql. 


## Excel verification
All 104 performance indicator cells and 192 operations rows matched the input checks after export. The workbook archive, chart, PivotTable definition and validation list were checked. Changing the trend selector to six removed the first six values and restoring twelve returned them in the calculation engine. No native Excel UI tests were performed.

## Power BI
Checked the project definitions and embedded source tables. Desktop is required for visual, DAX and refresh testing. The screenshots are rendered from Excel.
