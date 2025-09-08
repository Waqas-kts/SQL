CREATE TABLE Books (
Book_ID SERIAL PRIMARY KEY,
Title VARCHAR(100),
Author VARCHAR(100),
Genre VARCHAR(50),
Published_Year INT,
Price NUMERIC(10,2),
Stock INT
);

CREATE TABLE Customers (
Customer_ID SERIAL PRIMARY KEY,
Name VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR(15),
City VARCHAR(50),
Country VARCHAR(150)
);


CREATE TABLE Orders(
Order_ID SERIAL PRIMARY KEY,
Customer_ID INT REFERENCES Customers(Customer_ID),
Book_ID INT REFERENCES Books(Book_ID),
Order_Date DATE,
Quantity INT,
Total_Amount NUMERIC(10,2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


--1) Retrieve all the books from fiction genre
SELECT * FROM Books
where genre = 'Fiction';

--2)Find Books published after year 1950
SELECT * FROM Books
WHERE published_year > 1950;

--3) List all the customers from canada
SELECT * FROM Customers
WHERE country = 'Canada';

--4)Show orders placed in November 2023
SELECT * FROM Orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

--5)Retrieve the total stocks of books available
SELECT SUM(stock) AS Total_stock
from Books;

--6)Find the details of the most expensive book
SELECT * FROM BOOKS
ORDER BY PRICE DESC
LIMIT 1;

--7) Show all Customers who ordered more than 1 quantity of Book
SELECT * FROM Orders
where quantity > 1;

--8) Retrieve all the orders where total amount exceeds $20
SELECT * FROM Orders
WHERE total_amount > 20;

--9) List all the genres available in books table
SELECT DISTINCT genre from Books;

--10) Find the book with the lowest stock
SELECT * FROM BOOKS
ORDER BY stock
LIMIT 1;

--11)Calculate the total revenue generated from all orders
SELECT SUM (total_amount) AS revenue
FROM Orders;

--Advance Questions

--1) Retrieve the total number of books sold for each genre
SELECT b.genre, SUM(o.quantity) AS Total_books_sold
FROM orders o
JOIN
books b ON o.book_id = b.book_id
Group by b.genre;

--2) Find the average price of books in the fantacy genre
Select AVG(price) AS Average_price
FROM Books
where genre = 'Fantasy';

--3) List customers who have placed atleast 2 orders
SELECT o.customer_id, c.name, COUNT(o.Order_id) AS ORDER_COUNT 
FROM orders o
JOIN Customers c ON c.customer_id = o.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT (Order_id) >=2;

--4) Find the most frequently ordered book
SELECT b.book_id, b.title, COUNT(o.order_id) AS COUNT_BOOK
FROM orders o
JOIN books b ON b.book_id = o.book_id
GROUP BY b.book_id, b.title
ORDER BY COUNT_BOOK DESC LIMIT 1;

--5) Show the top 3 most expensive books of Genre 'Fantasy'
SELECT * FROM books
where genre = 'Fantasy' 
ORDER BY price DESC LIMIT 3;

--6) Retrieve the total quantity of books sold by each author
SELECT b.author, SUM(o.quantity) AS Books_sold
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.book_id, b.author;

--7) List the cities where customers who spent over $30 are located
SELECT DISTINCT c.city, total_amount
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
where total_amount > 30;

--8) Find the customer who spent the most on orders
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_spent DESC LIMIT 1;

--9) Calculate the stock remaining after fulfilling all orders
SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS order_quantity,
		b.stock- COALESCE(SUM(o.quantity),0) AS remaining_quantity
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id ORDER BY b.book_id;