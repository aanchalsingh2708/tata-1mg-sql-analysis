# Tata 1mg SQL Analysis

Ad hoc SQL analysis of an online pharmacy's orders, delivery speed, and sales trends, done in PostgreSQL.

## Business Problem
Business teams (analytics, pharmacy ops, express delivery, category management) needed quick answers about orders, delivery delays, and seasonal sales. Writing SQL queries gave those answers directly, before any dashboard was built. This project answers six of those questions.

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
5. **Q5, Pune's slowest hour:** average express delivery time by hour of day in Pune (`sql/06_pune_hourly_delay.sql`)
6. **Q6, cancellations by payment mode:** cancellation rate for COD vs UPI vs Card vs Wallet (`sql/07_cod_cancellation.sql`)

## Key Findings
**Q1, October 2026:** 1,800 orders, 1,658 delivered (92%), revenue ₹18.97 lakh, AOV ₹1,144. About 8% of orders never became revenue (cancelled or returned).

**Q2, order share by city:** Orders are concentrated in a few metros. Delhi (16.74%), Bengaluru (15.00%) and Mumbai (13.10%) together account for about 45% of all orders, and the top 10 cities for about 87%.

**Q3, express delivery delays:** Pune is a clear outlier: 28.22% of its express orders took over 60 minutes, versus 6-8% in the other nine express cities (Delhi is next at 8.13%). Only 10 of 15 cities offer express.
*Metric: % of express orders (delivered or later returned) taking more than 60 minutes from order to delivery. Cancelled orders are excluded.*

**Q4, Fever & Cold YoY growth (Sep-Oct 2026 vs Sep-Oct 2025):** Fulfilled sales on delivered orders grew in every region, about 58% overall (₹1.06 lakh to ₹1.68 lakh), so this was not a purely regional spike. But North nearly doubled (+98.46%) and drove about 61% of the total increase. East was slowest (+24.47%) and South was just under 30%. Central's +46.45% is on a small base (about ₹3,200 in 2025), so it is less meaningful.
*Metric: sales = quantity × unit price, fulfilled items on delivered orders only.*

**Q5, Pune express delays by hour:** Delivery is slowest in the evening, 6 pm to 10 pm (about 57 min average, a third of Pune's express orders), but the gap is small: Pune's overall average is about 54 min, and even off-peak hours are around 50 min. Time of day alone does not explain Pune's 28% of orders over 60 minutes, because the slowness is spread across the whole day. Hours 1, 3 and 4 have fewer than 5 orders each and are ignored.
*Possible reasons (hypotheses, not tested with this data):* too few delivery riders for Pune's order volume, long distances between dark stores and customers, evening traffic and demand peaks, or slow order packing at the store. The dataset has no rider, store or distance columns, so confirming any of these would need that data.
*Metric: average minutes from order to delivery, grouped by the hour the order was placed; delivered and returned express orders only.*

**Q6, cancellations by payment mode:** COD orders are not cancelled meaningfully more often than UPI or card. Cancellation rates are close across all modes: Wallet 5.22%, COD 4.62%, Card 4.56%, UPI 4.25% (overall 4.45%, 1,335 of 29,998 orders). The COD vs UPI gap of 0.37 points is small enough that it may just be noise. Wallet is slightly higher, which could be failed payments or refunds, but this is a hypothesis the data can't test.
*Metric: cancelled orders ÷ all orders in each payment mode, Jan 2025 to Oct 2026.*

## Credits
Dataset and project idea by @analyticswithayushi (simulated data, not affiliated with Tata 1mg). Ported from MySQL to PostgreSQL.
