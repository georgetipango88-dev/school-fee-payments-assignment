# School Fee Payments Database Assignment

## Project Overview

This project demonstrates how to use PostgreSQL to manage school fee payment records.

The assignment includes:

- Creating a table
- Inserting sample payment records
- Retrieving stored data
- Using `EXPLAIN ANALYZE`
- Creating an index
- Using transactions
- Undoing changes with `ROLLBACK`
- Generating a monthly fee collection summary

## Technologies Used

- PostgreSQL
- SQL
- pgAdmin PSQL Tool
- Git
- GitHub

## Database Table

The project uses a table called `fee_payments`.

| Column | Data Type | Description |
|---|---|---|
| id | SERIAL | Automatically generated primary key |
| student_id | INTEGER | Identifies the student |
| amount_paid | NUMERIC(10,2) | Amount paid |
| payment_method | VARCHAR(50) | Method used to make the payment |
| payment_date | DATE | Date of payment |

## SQL Tasks Completed

### 1. Create the Table

The `fee_payments` table was created with a primary key and required payment fields.

### 2. Insert Sample Records

Five sample fee payment records were inserted.

### 3. Verify the Data

The records were displayed using:

```sql
SELECT * FROM fee_payments;