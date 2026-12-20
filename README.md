# Tata 1mg SQL Analysis

Ad hoc SQL analysis of an online pharmacy's orders, delivery speed, and sales trends, done in PostgreSQL.

## Business Problem
(Write 2-3 lines later: what the business wanted to know and why SQL was used instead of building a dashboard first.)

## Tools
- PostgreSQL 18
- pgAdmin

## Data Model
![ERD](screenshots/erd_pgadmin.png)
*ERD generated from the PostgreSQL database via pgAdmin.*

9 tables: cities, customers, products, orders, order_items, lab_tests, phlebotomists, lab_bookings, consultations. Period covered: Jan 2025 to Oct 2026.

## Database Setup
1. Create a PostgreSQL database named `tata_1mg`.
2. Run `sql/01_schema.sql` to create the tables.
3. Load the data: it is not included in this repo. Get it from the original creator (see Credits).

## Questions Answered
1. October 2026 performance: total orders, delivered orders, revenue, AOV
2. Order share and express delivery delays by city
3. Order origins by city/region
4. Fever and cold YoY sales growth by region

## Key Findings
(Fill in as you finish each query.)

## Credits
Dataset and project idea by @analyticswithayushi (simulated data, not affiliated with Tata 1mg). Ported from MySQL to PostgreSQL.
