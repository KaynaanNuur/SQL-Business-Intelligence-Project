USE sql_business_intelligence;

INSERT INTO Customers VALUES
(1,'John Smith','Canada'),
(2,'Sarah Johnson','USA'),
(3,'Michael Brown','Canada'),
(4,'Emily Davis','UK'),
(5,'David Wilson','USA');

INSERT INTO Products VALUES
(1,'Laptop',1200.00),
(2,'Monitor',300.00),
(3,'Keyboard',80.00),
(4,'Mouse',50.00),
(5,'Headphones',150.00);

INSERT INTO Orders VALUES
(1,1,1,1,'2025-01-10'),
(2,1,3,2,'2025-01-15'),
(3,2,2,1,'2025-02-01'),
(4,3,1,1,'2025-02-20'),
(5,4,5,2,'2025-03-05'),
(6,5,4,3,'2025-03-18'),
(7,2,1,1,'2025-04-02'),
(8,3,2,2,'2025-04-11'),
(9,1,5,1,'2025-05-08'),
(10,4,3,4,'2025-05-15');