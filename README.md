# SQL Accounting Views Demo

A small T-SQL (SQL Server) project demonstrating how accounting and bookkeeping firms can turn messy monthly transaction exports into clean reporting and exception-audit views.

## Data Disclaimer
All records in this repository are 100% synthetic demonstration data. No real client or financial data is included.

## Repository Structure
* `sql/01_schema_and_views.sql` — Schema creation, demo transactions table, monthly revenue view, and exception audit view.
* `sql/02_checks.sql` — Verification queries to check row counts, totals, and flagged transactions.

## How to Run
1. Open SQL Server Management Studio (SSMS) and connect to a test/local database.
2. Run `sql/01_schema_and_views.sql`.
3. Run `sql/02_checks.sql` to verify the outputs.

## Next Steps
* Add duplicate-detection checks (matching date, amount, and description).
* Build reconciliation checks comparing raw vs. posted totals.
