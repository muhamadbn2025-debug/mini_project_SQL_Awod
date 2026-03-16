-- DML (INSERT TO)
INSERT INTO users values
(1,'Andi','andi@mail.com','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(2,'Budi','budi@mail.com','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(3,'Citra','citra@mail.com','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(4,'Dina','dina@mail.com','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(5,'Eko','eko@mail.com','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(6,'Fajar','fajar@mail.com','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(7,'Gina','gina@mail.com','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(8,'Hadi','hadi@mail.com','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(9,'Indra','indra@mail.com','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(10,'Joko','joko@mail.com','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin');

INSERT INTO product_category values
(1,'Ebook','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(2,'Template','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(3,'UI Kit','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(4,'Source Code','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(5,'Audio','2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin');

INSERT INTO products values
(1,'Ebook JavaScript',75000,10,1,1,'2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(2,'Ebook Python',80000,5,2,1,'2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(3,'Website Template',150000,8,3,2,'2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(4,'Mobile UI Kit',200000,6,4,3,'2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(5,'React Source Code',350000,3,5,4,'2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(6,'Vue Template',120000,7,6,2,'2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(7,'Logo Design Pack',90000,5,7,3,'2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(8,'Music Background Pack',250000,2,8,5,'2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(9,'Sound Effect Pack',180000,4,9,5,'2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin'),
(10,'Figma UI Kit',300000,0,10,3,'2026-03-15 20:42:40', 'Admin', '2026-03-15 20:42:40', 'Admin');

-- SQL FUNDAMENTALS

-- Tampilkan seluruh Produk dari tabel.
SELECT * FROM products;

-- Tampilkan nama dan harga produk saja
SELECT product_name, price
FROM products;

-- Tampilkan produk dengan harga antara 50.000 sampai 200.000.
SELECT *
FROM products
WHERE price BETWEEN 50000 AND 200000;

-- Tampilkan produk yang memiliki stok 0 ATAU harga di atas 500.000.
SELECT *
FROM products
WHERE stock = 0 OR price > 500000;

-- Tampilkan 5 produk dengan harga tertinggi.
SELECT *
FROM products
ORDER BY price DESC
LIMIT 5;

-- AGGREGATE AND CONDITIONAL LOGIC

-- Hitung total user yang terdaftar.
SELECT COUNT(*) AS total_users
FROM users;

-- Hitung total produk yang tersedia.
SELECT COUNT(*) AS total_products
FROM products;

-- Hitung jumlah Produk per kategori 
SELECT category_id, COUNT(*) AS total_produk
FROM products
GROUP BY category_id;

-- Hitung rata-rata harga produk per kategori.
SELECT category_id, AVG(price) AS avg_price
FROM products
GROUP BY category_id;

-- Tampilkan kategori yang memiliki lebih dari 3 produk.
SELECT category_id, COUNT(*) AS total_produk
FROM products
GROUP BY category_id
HAVING COUNT(*) > 3;

-- JOIN STATEMENTS

-- Tampilkan daftar produk beserta nama kategorinya.
SELECT p.product_name, c.category_name
FROM products p
INNER JOIN product_category c
ON p.category_id = c.category_id;

-- Tampilkan semua kategori meskipun belum memiliki produk.
SELECT c.category_name, p.product_name
FROM product_category c
LEFT JOIN products p
ON c.category_id = p.category_id;

-- Tampilkan semua user meskipun belum pernah membeli produk.
SELECT u.name, t.transaction_id
FROM users u
LEFT JOIN transactions t
ON u.user_id = t.user_id;

-- Tampilkan daftar transaksi beserta nama buyer.
SELECT t.transaction_id, u.name AS buyer
FROM transactions t
INNER JOIN users u
ON t.user_id = u.user_id;

-- Tampilkan daftar produk beserta nama user yang mengupload produk tersebut.
SELECT p.product_name, u.name
FROM products p
INNER JOIN users u
ON p.user_id = u.user_id;

-- TAMBAHAN TABLE TRANSACTION
CREATE TABLE `transactions` (
    `transaction_id` INT unsigned not NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` INT not NULL,
    `product_id` INT not NULL,
    `transaction_date` DATETIME not null
    );

INSERT INTO transactions VALUES
(1,1,2,'2024-01-01'),
(2,3,3,'2024-01-02'),
(3,2,4,'2024-01-03'),
(4,4,5,'2024-01-04');

