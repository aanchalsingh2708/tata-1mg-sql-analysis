# Tata 1mg SQL Analysis

Ad hoc SQL analysis of an online pharmacy's orders, delivery speed, and sales trends, done in PostgreSQL.

## Business Problem
Business teams (analytics, pharmacy ops, express delivery, category management) needed quick answers about orders, delivery delays, and seasonal sales. Writing SQL queries gave those answers directly, before any dashboard was built. This project answers four of those questions.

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
1. **Q1, last month at a glance:** October 2026 total orders, delivered orders, revenue, AOV (`sql/02_core_metrics.sql`)
2. **Q2, where our orders come from:** top 10 cities by orders with % share (`sql/03_order_share_by_city.sql`)
3. **Q3, the 60-minute promise:** % of express orders delivered after 60 minutes, by city (`sql/04_express_delay.sql`)
4. **Q4, national spike or regional?:** Fever & Cold sales, Sep-Oct 2026 vs Sep-Oct 2025, by region, with YoY growth (`sql/05_yoy_growth.sql`)

## Key Findings
**Q1, October 2026:** 1,800 orders, 1,658 delivered (92%), revenue ₹18.97 lakh, AOV ₹1,144. About 8% of orders never became revenue (cancelled or returned).

**Q2, order share by city:** Orders are concentrated in a few metros. Delhi (16.74%), Bengaluru (15.00%) and Mumbai (13.10%) together account for about 45% of all orders, and the top 10 cities for about 87%.

**Q3, express delivery delays:** Pune is a clear outlier: 28.22% of its express orders took over 60 minutes, versus 6-8% in the other nine express cities (Delhi is next at 8.13%). Only 10 of 15 cities offer express.
*Metric: % of express orders (delivered or later returned) taking more than 60 minutes from order to delivery. Cancelled orders are excluded.*

**Q4, Fever & Cold YoY growth (Sep-Oct 2026 vs Sep-Oct 2025):** Fulfilled sales on delivered orders grew in every region, about 58% overall (₹1.06 lakh to ₹1.68 lakh), so this was not a purely regional spike. But North nearly doubled (+98.46%) and drove about 61% of the total increase. East was slowest (+24.47%) and South was just under 30%. Central's +46.45% is on a small base (about ₹3,200 in 2025), so it is less meaningful.
*Metric: sales = quantity × unit price, fulfilled items on delivered orders only.*

## Credits
Dataset and project idea by @analyticswithayushi (simulated data, not affiliated with Tata 1mg). Ported from MySQL to PostgreSQL.
