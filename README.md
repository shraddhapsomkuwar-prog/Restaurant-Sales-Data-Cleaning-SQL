# Restaurant Sales Data Cleaning (MySQL)

## Project Overview
Cleaned and standardized a raw restaurant sales dataset in MySQL to prepare it for Exploratory Data Analysis (EDA). All transformations were executed on staging tables to preserve the integrity of the original raw data.

## Key Cleaning Steps
- **Staging Tables:** Created staging copies (`restaurant_sales_data_staging` & `staging2`) before making modifications.
- **Removed Duplicates:** Identified and deleted duplicate order rows using `ROW_NUMBER()` with `PARTITION BY`.
- **Standardized Data:** Trimmed extra whitespace (`TRIM()`), unified item and payment labels, and converted `Order Date` from `TEXT` to `DATE` via `STR_TO_DATE()`.
- **Handled Missing Values:** Standardized blank spaces into `NULL` and populated recoverable missing `Item` names using a `SELF JOIN` on `Category` and `Price`.
- **Schema Finalization:** Dropped the temporary `row_num` helper column (`ALTER TABLE ... DROP COLUMN`).

## Files Included
- `restaurant_sales_data_cleaning.sql` — Full MySQL script for the data cleaning workflow.
- `restaurant_sales_cleaned.csv` — Final cleaned dataset ready for analysis.
