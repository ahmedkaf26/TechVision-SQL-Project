# TechVision Company — SQL Database Project

A beginner-friendly MySQL project that creates a fictional company database, inserts sample records, and runs SQL queries to extract business facts and statistics.

> **Important:** All company names, employees, customers, products, and transactions are fictional training data.

## Requirements
- MySQL 8.0 or newer
- MySQL Workbench, phpMyAdmin, or another MySQL client

## Project contents
- `techvision.sql` — creates the database and six related tables, inserts sample data, and runs analytical queries.
- `README.md` — setup instructions and project overview.

## Database tables
1. `Departments` — company departments.
2. `Employees` — employees, salaries, and department references.
3. `Customers` — customer names and cities.
4. `Products` — products and current list prices.
5. `Orders` — order date, customer, employee, and status.
6. `Order_Details` — products, quantities, and unit prices recorded at sale time.

## How to run
1. Open MySQL Workbench and connect to your MySQL server.
2. Open `techvision.sql`.
3. Execute the script.
4. The script creates and selects the `TechVision` database, creates its tables, inserts the sample data, and runs the analysis queries.
5. To inspect the tables, run for example:

```sql
USE TechVision;
SELECT * FROM Employees;
SELECT * FROM Orders;
```

## Included analysis
- Employee count and salary statistics.
- Employee count by department.
- Total revenue from completed orders.
- Best-selling products by quantity.
- Highest-value customer.
- Order counts by status.
- Monthly revenue.
- Salary cost by department.
- Total value of each completed order.

## Notes
- Revenue queries include only orders with status `Completed`.
- `Order_Details.unit_price` preserves the price at the time of sale.
- The script uses `DROP TABLE IF EXISTS` before recreating tables. **Running it again deletes and rebuilds these project tables**, so do not run it against a database containing data you need to keep.
