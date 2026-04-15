
DROP TABLE IF EXISTS OrderDetails;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Customers;


CREATE TABLE Customers(
    Customer_id INT PRIMARY KEY,
    Customer_name VARCHAR(50),
    Customer_city VARCHAR(50)
);

CREATE TABLE Books(
    Book_id INT PRIMARY KEY,
    Book_title VARCHAR(50),
    Book_price INT
);

CREATE TABLE Orders ( 
    order_id INT PRIMARY KEY,
    customer_id INT, 
    FOREIGN KEY (customer_id) REFERENCES Customers(Customer_id)
);

CREATE TABLE OrderDetails (
    order_id INT,
    book_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (book_id) REFERENCES Books(Book_id)
);


INSERT INTO Customers VALUES
(1, 'Kaviya', 'Chennai'),
(2, 'Lily', 'Bangalore'),
(3, 'Priya', 'Delhi');

INSERT INTO Books VALUES
(101, 'Alchemist', 500),
(102, 'Ikigai', 800),
(103, 'Metamorphosis', 600);

INSERT INTO Orders VALUES
(1, 1),
(2, 2),
(3, 1);

INSERT INTO OrderDetails VALUES
(1, 101, 2),
(1, 102, 1),
(2, 103, 3),
(3, 101, 1);




SELECT c.Customer_name, o.order_id
FROM Customers c
JOIN Orders o
ON c.Customer_id = o.customer_id;

-- 2. Total Orders per Customer (includes no orders)
SELECT c.Customer_name, COUNT(o.order_id) AS total_orders
FROM Customers c
LEFT JOIN Orders o 
ON c.Customer_id = o.customer_id
GROUP BY c.Customer_name;


SELECT 
    c.Customer_name,
    SUM(b.Book_price * od.quantity) AS total_spent
FROM Customers c
JOIN Orders o ON c.Customer_id = o.customer_id
JOIN OrderDetails od ON o.order_id = od.order_id
JOIN Books b ON od.book_id = b.Book_id
GROUP BY c.Customer_name;


SELECT 
    b.Book_title,
    SUM(od.quantity) AS total_sold
FROM Books b
JOIN OrderDetails od ON b.Book_id = od.book_id
GROUP BY b.Book_title
ORDER BY total_sold DESC;


SELECT c.Customer_name
FROM Customers c
LEFT JOIN Orders o 
ON c.Customer_id = o.customer_id
WHERE o.order_id IS NULL;


SELECT 
    b.Book_title,
    SUM(od.quantity) AS total_quantity
FROM Books b
JOIN OrderDetails od ON b.Book_id = od.book_id
GROUP BY b.Book_title;


SELECT 
    SUM(b.Book_price * od.quantity) AS total_revenue
FROM Books b
JOIN OrderDetails od ON b.Book_id = od.book_id;


SELECT 
    order_id,
    SUM(quantity) AS total_items
FROM OrderDetails
GROUP BY order_id
HAVING SUM(quantity) > 2;


SELECT 
    c.Customer_name,
    b.Book_title,
    od.quantity,
    b.Book_price,
    (b.Book_price * od.quantity) AS total_price
FROM Customers c
JOIN Orders o ON c.Customer_id = o.customer_id
JOIN OrderDetails od ON o.order_id = od.order_id
JOIN Books b ON od.book_id = b.Book_id;
