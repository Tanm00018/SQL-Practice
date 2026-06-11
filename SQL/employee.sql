CREATE TABLE Employee (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    dept VARCHAR(50)
);

CREATE TABLE Salary (
    id INT,
    total_salary DECIMAL(10,2),
    financial_year VARCHAR(10),
    FOREIGN KEY (id) REFERENCES Employee(id)
);

CREATE TABLE Performance (
    id INT,
    ratings INT,
    tag VARCHAR(20),
    FOREIGN KEY (id) REFERENCES Employee(id)
);

INSERT INTO Employee VALUES
(1, 'Rahul', 'IT'),
(2, 'Priya', 'HR'),
(3, 'Amit', 'Finance'),
(4, 'Neha', 'Marketing'),
(5, 'Vikas', 'IT'),
(6, 'Sneha', 'HR'),
(7, 'Arjun', 'Finance'),
(8, 'Pooja', 'Marketing'),
(9, 'Karan', 'IT'),
(10, 'Riya', 'HR');

INSERT INTO Salary VALUES
(1, 800000, '2025-26'),
(2, 600000, '2025-26'),
(3, 900000, '2025-26'),
(4, 750000, '2025-26'),
(5, 850000, '2025-26'),
(6, 650000, '2025-26'),
(7, 950000, '2025-26'),
(8, 700000, '2025-26'),
(9, 820000, '2025-26'),
(10, 680000, '2025-26');

INSERT INTO Performance VALUES
(1, 4, 'Good'),
(2, 3, 'Poor'),
(3, 5, 'Excellent'),
(4, 4, 'Good'),
(5, 5, 'Excellent'),
(6, 2, 'Poor'),
(7, 5, 'Excellent'),
(8, 4, 'Good'),
(9, 3, 'Good'),
(10, 2, 'Poor');

SELECT e.id, e.name, e.dept, s.total_salary,  s.financial_year, p.ratings, p.tag
FROM Employee e INNER JOIN Salary s ON e.id = s.id INNER JOIN Performance p ON e.id = p.id;

SELECT e.id, e.name, e.dept, p.ratings, p.tag
FROM Employee e JOIN Performance p ON e.id = p.id WHERE p.tag IN ('Good', 'Excellent');

SELECT e.id, e.name, e.dept, s.total_salary
FROM Employee e JOIN Salary s ON e.id = s.id
WHERE s.total_salary >=(SELECT MAX(total_salary) FROM Salary);


SELECT id, name, dept, total_salary
FROM (SELECT e.id, e.name, e.dept, s.total_salary,
PERCENT_RANK() OVER (ORDER BY s.total_salary DESC) AS pr
FROM Employee e JOIN Salary s ON e.id = s.id) t
WHERE pr <= 0.10;
