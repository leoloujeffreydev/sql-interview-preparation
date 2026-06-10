SET search_path TO warehouse;

INSERT INTO customers VALUES
(1, 'Alice', 'Dubai'),
(2, 'Bob', 'Abu Dhabi'),
(3, 'Charlie', 'Dubai'),
(4, 'Diana', 'Sharjah'),
(5, 'Ethan', 'Dubai');

INSERT INTO orders VALUES
(101, 1, '2026-01-10', 500),
(102, 2, '2026-01-11', 300),
(103, 1, '2026-01-15', 700),
(104, 3, '2026-01-16', 200),
(105, 2, '2026-01-18', 400),
(106, 5, '2026-01-20', 900);

INSERT INTO employees VALUES
(1, 'John', 'IT', 12000),
(2, 'Mary', 'HR', 9000),
(3, 'Sam', 'IT', 15000),
(4, 'Jane', 'Finance', 11000),
(5, 'Mike', 'HR', 9000);

INSERT INTO monthly_sales VALUES
(1, 'Jan', 10000),
(2, 'Feb', 12000),
(3, 'Mar', 9000),
(4, 'Apr', 15000);