-- ============================================
-- SCHOOL FEE PAYMENTS DATABASE ASSIGNMENT
-- ============================================

-- Step 1: Create the fee_payments table
CREATE TABLE fee_payments (
    id SERIAL PRIMARY KEY,
    student_id INTEGER NOT NULL,
    amount_paid NUMERIC(10, 2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_date DATE NOT NULL
);

-- Step 2: View the table structure
\d fee_payments

-- Step 3: Insert sample payment records
INSERT INTO fee_payments (
    student_id,
    amount_paid,
    payment_method,
    payment_date
)
VALUES
    (101, 500.00, 'Cash', '2026-01-15'),
    (102, 750.00, 'Bank Transfer', '2026-01-20'),
    (101, 300.00, 'Mobile Money', '2026-02-05'),
    (103, 900.00, 'Cash', '2026-02-18'),
    (104, 650.00, 'Bank Transfer', '2026-03-10');

-- Step 4: Verify the inserted data
SELECT * FROM fee_payments;

-- Step 5: Update the table statistics
ANALYZE fee_payments;

-- Step 6: Check query performance before creating an index
EXPLAIN ANALYZE
SELECT *
FROM fee_payments
WHERE student_id = 101;

-- Step 7: Create an index on student_id
CREATE INDEX idx_fee_payments_student_id
ON fee_payments(student_id);

-- Step 8: View the table structure and confirm the index
\d fee_payments

-- Step 9: Check query performance after creating the index
EXPLAIN ANALYZE
SELECT *
FROM fee_payments
WHERE student_id = 101;

-- Step 10: Start a transaction
BEGIN;

-- Step 11: Insert a temporary payment
INSERT INTO fee_payments (
    student_id,
    amount_paid,
    payment_method,
    payment_date
)
VALUES
    (105, 1000.00, 'Mobile Money', '2026-03-15');

-- Step 12: Verify the temporary payment
SELECT *
FROM fee_payments
WHERE student_id = 105;

-- Step 13: Undo the transaction
ROLLBACK;

-- Step 14: Confirm that the temporary payment was removed
SELECT *
FROM fee_payments
WHERE student_id = 105;

-- Step 15: Generate a monthly fee collection summary
SELECT
    DATE_TRUNC('month', payment_date) AS month,
    SUM(amount_paid) AS total_collected
FROM fee_payments
GROUP BY DATE_TRUNC('month', payment_date)
ORDER BY month;