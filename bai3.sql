CREATE DATABASE dtb_bt3;
USE dtb_bt3;

DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS authors;
DROP TABLE IF EXISTS customers;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birth_year SMALLINT CHECK (birth_year > 1000 AND birth_year <= 2026),
    nationality VARCHAR(50) NOT NULL
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(255) NOT NULL,
    author_id INT NOT NULL,
    price DECIMAL(19,4) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year SMALLINT NOT NULL CHECK (publish_year > 1000 AND publish_year <= 2026),
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyen Nhat Anh', 1955, 'Vietnam'),
('Agatha Christie', 1890, 'British'),
('Dale Carnegie', 1888, 'American');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mat Biec', 'Van hoc', 1, 50000, 1990),
('Toi thay hoa vang tren co xanh', 'Van hoc', 1, 60000, 2010),
('Murder on the Orient Express', 'Trinh tham', 2, 120000, 1934),
('And Then There Were None', 'Trinh tham', 2, 110000, 1939),
('The ABC Murders', 'Trinh tham', 2, 100000, 1936),
('How to Win Friends and Influence People', 'Ky nang', 3, 150000, 1936),
('The Leader in You', 'Ky nang', 3, 130000, 1993),
('Public Speaking for Success', 'Ky nang', 3, 140000, 1926);

INSERT INTO customers (full_name, email, phone) VALUES
('Tran Van A', 'a@gmail.com', '0900000001'),
('Le Thi B', 'b@gmail.com', '0900000002'),
('Pham Van C', 'c@gmail.com', '0900000003'),
('Nguyen Thi D', 'd@gmail.com', '0900000004'),
('Hoang Van E', 'e@gmail.com', '0900000005');


SELECT *
FROM books
WHERE category = 'Trinh tham'
AND price < 100000;

SELECT *
FROM customers
WHERE email LIKE '%@gmail.com';

SELECT *
FROM books
ORDER BY price DESC
LIMIT 3;

UPDATE books
SET price = price * 0.9
WHERE publish_year < 2020;

SELECT * FROM books;