-- PROJECT: Expense Tracker (PostgreSQL)
-- Goal: find out where the money goes. Data is made up.

CREATE TABLE expenses (
  item TEXT,
  category TEXT,
  amount NUMERIC,
  expense_date DATE
);

INSERT INTO expenses VALUES
('Lunch', 'Food', 8.50, '2026-12-01'),
('Bus fare', 'Transport', 2.75, '2026-12-01'),
('Coffee', 'Food', 4.25, '2026-12-02'),
('Phone bill', 'Bills', 30.00, '2026-12-03'),
('Movie ticket', 'Entertainment', 12.00, '2026-12-05'),
('Groceries', 'Food', 45.60, '2026-12-06'),
('Train fare', 'Transport', 5.50, '2026-12-08'),
('Internet', 'Bills', 50.00, '2026-12-10'),
('Notebook', 'School', 3.20, '2026-12-11'),
('Dinner', 'Food', 18.00, '2026-12-13'),
('Game', 'Entertainment', 20.00, '2026-12-15'),
('Taxi', 'Transport', 11.40, '2026-12-18'),
('Electricity', 'Bills', 42.30, '2026-12-20'),
('Pens', 'School', 2.50, '2026-12-22'),
('Snacks', 'Food', 6.75, '2026-12-24');

-- 1. Total spent? Finding: 262.75
SELECT SUM(amount) AS total_spent FROM expenses;

-- 2. Spending by category? Finding: Bills is highest (122.30)
SELECT category, SUM(amount) AS total
FROM expenses
GROUP BY category
ORDER BY total DESC;

-- 3. Top 3 expenses? Finding: Internet, Groceries, Electricity
SELECT item, amount
FROM expenses
ORDER BY amount DESC
LIMIT 3;

-- 4. Average expense? Finding: 17.52
SELECT ROUND(AVG(amount), 2) AS average_expense FROM expenses;

-- 5. Purchases from Dec 15? Finding: 5 purchases
SELECT item, amount, expense_date
FROM expenses
WHERE expense_date >= '2026-12-15'
ORDER BY expense_date;