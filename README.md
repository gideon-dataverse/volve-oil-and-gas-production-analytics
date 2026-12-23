# Volve Oil and Gas Production Analytics

An end-to-end oil and gas production analytics project covering data
inspection, data cleaning, data quality assessment, PostgreSQL
validation and analysis, and development of an interactive, multi-page
Power BI dashboard.

## Project Overview

This project analyses the supplied Volve production dataset to
understand production and water-injection activity across the available
wellbores and reporting period. The workflow covers source-data
inspection, preparation, SQL validation, analysis, dashboard
development, and documentation.

## Objectives

-   Inspect and profile the dataset before transformation.
-   Investigate and document data quality issues.
-   Prepare a cleaned dataset while preserving the original source.
-   Validate the cleaned data in PostgreSQL.
-   Analyse oil, gas, and water production by wellbore and time period.
-   Analyse water injection activity.
-   Present results in an interactive Power BI report.
-   Provide reproducible SQL scripts and project documentation.

## Dataset

  Attribute                                           Result
  -------------------- -------------------------------------
  Records                                             15,634
  Columns                                                 24
  Distinct wellbores                                       7
  Date coverage          1 September 2007 -- 1 December 2016

The dataset includes date and well identifiers, operating hours,
pressure and temperature measurements, choke measurements, production
and injection volumes, flow classification, and well type.

**Measurement-unit note:** The physical units for oil, gas, water, and
injection volume fields were not independently verified. Results are
reported in dataset volume units; no unverified physical unit has been
assigned.

## Tools and Technologies

-   **Power BI Desktop** --- interactive report development.
-   **Power Query** --- data inspection, transformation, cleaning, and
    profiling.
-   **PostgreSQL 18** --- data import, schema validation, quality
    checks, and analytical SQL.
-   **Microsoft Excel** --- working-data inspection and export.
-   **Microsoft Word** --- project documentation.
-   **GitHub** --- version control and portfolio publication.

## Methodology

### Data preparation

The original source was preserved separately from working and cleaned
outputs. Power Query was used for inspection and preparation, with a
separate cleaning query maintained.

Key preparation decisions: - Replaced 2,312 zero values in
`AVG_DOWNHOLE_TEMPERATURE` with NULL, based on the supplied README
identifying those values as placeholders. - Standardised 6,654 empty
strings in `AVG_DOWNHOLE_TEMPERATURE` to NULL. - Standardised 6,473
empty strings in `AVG_CHOKE_UOM` to NULL. - Removed the technical index
column from the cleaned output. - Retained other zero values, negative
water-volume observations, operating-hour values above 24, and
classification inconsistencies where evidence did not justify changing
them.

The cleaned CSV contains 15,634 records and 24 columns.

### Data quality assessment

  Check                                                           Result
  ------------------------------------------------------------- --------
  Duplicate date--wellbore combinations                                0
  Duplicate complete records                                           0
  Negative `BORE_WAT_VOL` records                                      4
  Records with `ON_STREAM_HRS` greater than 24                        20
  Original zero temperature placeholders standardised to NULL      2,312
  Production records classified as `WELL_TYPE = WI`                   18

The 18 production records classified as `WI` were retained and
documented rather than reclassified without supporting evidence.

The dashboard's 86,099 missing values represent **NULL occurrences
across columns**, not a count of unique records. Data quality categories
may overlap.

### PostgreSQL validation

The cleaned CSV was imported into PostgreSQL 18 in the
`volve_production_analytics` database, using the
`public.daily_production` table. Validation confirmed 15,634 records and
24 columns, seven distinct wellbores, date coverage from 1 September
2007 through 1 December 2016, no NULL dates, and no duplicate
date--wellbore combinations or duplicate complete rows.

### Production analysis

Overall production totals:

  Measure                         Total
  ------------------ ------------------
  Oil production          10,037,080.61
  Gas production       1,475,370,435.94
  Water production        15,318,578.35

Production was also analysed by wellbore, year, and month. `F-12 H` had
the largest cumulative oil and gas totals among the wellbores in the
analysis, while `F-14 H` had the largest cumulative water production
total.

The highest monthly oil and gas totals occurred in December 2008. The
highest monthly water production occurred in October 2014.

### Water injection analysis

  Measure                                                                      Result
  ------------------------------------------------------ ----------------------------
  Injection records                                                             6,473
  Total recorded water injection                           30,330,133.53 volume units
  Average daily injection rate                              5,959.15 volume units/day
  Cumulative water injection-to-water production ratio                           1.98
  Wellbores with positive recorded injection                                        2

The two injection wellbores were `F-4 AH` and `F-5 AH`.

The average daily injection rate is a 24-hour-equivalent calculation
based on valid injection volumes and operating hours. It does not imply
that each well operated continuously for 24 hours per day.

The injection-to-production ratio is a cumulative field-level
water-volume ratio. It is **not** a recovery-efficiency measure and does
not establish a causal relationship between injection and production.

## Power BI Dashboard

The report contains four pages:

1.  **Production Overview** --- high-level production metrics and
    trends.
2.  **Wellbore Performance** --- production contribution and performance
    by wellbore.
3.  **Injection Analysis** --- water injection metrics, trends, and
    wellbore comparisons.
4.  **Data Quality** --- missing values and identified data quality
    categories.

The report includes page navigation and interactive elements such as
slicers and visual filtering. Dashboard screenshots are stored
separately.

Download the `.pbix` file and open it in **Power BI Desktop** to explore
the report interactively. GitHub does not render PBIX files as
interactive dashboards directly on the repository page.

## Repository Structure

``` text
volve-oil-and-gas-production-analytics/
├── 01_Original_Data/
├── 02_Working_Data/
│   └── Daily_Production_Working_Data.csv
├── 03_Cleaned_Data/
│   └── Daily_Production_Cleaned.csv
├── 04_Data_Quality_Assessment/
│   └── Data_Quality_Issue_Register
├── 05_PostgreSQL/
│   ├── 01_Create_Database_and_Table.sql
│   ├── 02_Import_Validation.sql
│   ├── 03_Schema_and_Data_Type_Validation.sql
│   ├── 04_Data_Quality_Validation.sql
│   ├── 05_Production_Analysis.sql
│   ├── 06_Injection_Analysis.sql
│   └── 07_Monthly_Production_and_Injection.sql
├── 06_Power_BI/
│   └── Volve_Production_Analytics.pbix
├── 07_Documentation/
│   ├── PostgreSQL_Validation_and_Production_Analysis_Report.docx
│   ├── Volve_Oil_and_Gas_Production_Analytics_Project_Documentation.docx
│   └── Volve_Oil_and_Gas_Production_Analytics_Project_Documentation.pdf
├── 08_Dashboard_Screenshots/
└── README.md
```

The tree describes the intended folder organisation; only files actually
uploaded will appear in the repository.

## Key Deliverables

-   Working and cleaned dataset exports.
-   Data quality issue register.
-   Seven PostgreSQL scripts for setup documentation, validation, and
    analysis.
-   PostgreSQL validation and production analysis report.
-   Four-page Power BI report and dashboard screenshots.
-   Comprehensive project documentation in Word and PDF formats.

## Limitations and Interpretation

-   Physical measurement units for the volume fields were not
    independently verified.
-   2016 annual production figures are partial-year results; monthly
    production and injection observations used in the time-series
    analysis extend through September 2016.
-   NULL values and true zero values are treated as different
    conditions.
-   Unusual observations and classification inconsistencies were
    retained where there was insufficient evidence to justify
    correction.
-   The analysis is descriptive and does not establish causal
    relationships or provide reservoir-engineering conclusions.

## Author

**Ferdinand Gideon Ekene**

------------------------------------------------------------------------

*Developed as a practical data analytics and business intelligence
portfolio project.*
