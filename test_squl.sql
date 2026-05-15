```sql
-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- ホスト: db
-- 生成日時: 2026 年 5 月 15 日 07:08
-- サーバのバージョン： 9.7.0
-- PHP のバージョン: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- データベース: `test_squl`
--

-- --------------------------------------------------------

--
-- テーブルの構造 `orders`
--

CREATE TABLE `orders` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `order_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- テーブルのデータのダンプ `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `order_date`) VALUES
(1, 1, '2024-05-01'),
(2, 1, '2024-05-15'),
(3, 2, '2024-06-01'),
(4, 3, '2024-05-20'),
(5, 4, '2024-06-03'),
(6, 5, '2024-06-05'),
(10, 1, '2025-06-10');

-- --------------------------------------------------------

--
-- テーブルの構造 `order_items`
--

CREATE TABLE `order_items` (
  `id` int NOT NULL,
  `order_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- テーブルのデータのダンプ `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`) VALUES
(1, 1, 1, 1),
(2, 1, 3, 2),
(3, 2, 2, 1),
(4, 3, 5, 1),
(5, 4, 4, 1),
(6, 4, 3, 1),
(8, 6, 1, 1),
(9, 6, 5, 2);

-- --------------------------------------------------------

--
-- テーブルの構造 `products`
--

CREATE TABLE `products` (
  `id` int NOT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `price` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- テーブルのデータのダンプ `products`
--

INSERT INTO `products` (`id`, `product_name`, `price`) VALUES
(1, 'テレビ', 60500),
(2, '冷蔵庫', 84700),
(3, '電子レンジ', 18150),
(4, '掃除機', 24200),
(5, '炊飯器', 21780);

-- --------------------------------------------------------

--
-- テーブルの構造 `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `created_at` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- テーブルのデータのダンプ `users`
--

INSERT INTO `users` (`id`, `name`, `age`, `gender`, `created_at`) VALUES
(1, '山田太郎', 28, 'male', '2024-01-10'),
(2, '佐藤花子', 35, 'female', '2024-03-15'),
(3, '鈴木次郎', 42, 'male', '2023-08-20'),
(4, '田中美咲', 24, 'female', '2022-11-05'),
(5, '高橋健一', 30, 'male', '2024-06-01');

-- --------------------------------------------------------

-- 設問1. usersテーブルの全データを取得するSQLを書く
SELECT * FROM users;

-- 設問2. 2024年に作成されたユーザーを取得するSQLを書く
SELECT *
FROM users
WHERE YEAR(created_at) = 2024;

-- 設問3. 30歳未満かつ女性(female)のユーザーを取得するSQLを書く
SELECT *
FROM users
WHERE age < 30
AND gender = 'female';

-- 設問4. productsテーブルから商品名(product_name)と価格(price)を取得するSQLを書く
SELECT product_name, price
FROM products;

-- 設問5. ordersとusersを結合してユーザー名と注文日を取得するSQLを書く
SELECT u.name, o.order_date
FROM orders o
JOIN users u
ON o.user_id = u.id;

-- 設問6. order_itemsとproductsを結合して商品名・数量・単価・金額を取得するSQLを書く
SELECT p.product_name,
       oi.quantity,
       p.price,
       (oi.quantity * p.price) AS total_price
FROM order_items oi
JOIN products p
ON oi.product_id = p.id;

-- 設問7. ユーザーごとの注文件数を取得するSQLを書く
SELECT u.name,
       COUNT(o.id) AS order_count
FROM users u
LEFT JOIN orders o
ON u.id = o.user_id
GROUP BY u.id, u.name;

-- 設問8. ユーザーごとの総購入金額を取得するSQLを書く
SELECT u.name,
       SUM(oi.quantity * p.price) AS total_amount
FROM users u
JOIN orders o ON u.id = o.user_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY u.id, u.name;

-- 設問9. 最も注文金額が高かったユーザーを取得するSQLを書く
SELECT u.name,
       SUM(oi.quantity * p.price) AS total_amount
FROM users u
JOIN orders o ON u.id = o.user_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY u.id, u.name
ORDER BY total_amount DESC
LIMIT 1;

-- 設問10. 商品ごとの合計購入数量を取得するSQLを書く
SELECT p.product_name,
       SUM(oi.quantity) AS total_quantity
FROM products p
JOIN order_items oi
ON p.id = oi.product_id
GROUP BY p.id, p.product_name;

-- 設問11. 注文が1回もないユーザーを取得するSQLを書く
SELECT u.*
FROM users u
LEFT JOIN orders o
ON u.id = o.user_id
WHERE o.id IS NULL;

-- 設問12. 1回の注文で2種類以上の商品を購入した注文IDを取得するSQLを書く
SELECT order_id
FROM order_items
GROUP BY order_id
HAVING COUNT(DISTINCT product_id) >= 2;

-- 設問13. 「テレビ」を注文したユーザー名を取得するSQLを書く
SELECT DISTINCT u.name
FROM users u
JOIN orders o ON u.id = o.user_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.product_name = 'テレビ';

-- 設問14. 注文日・ユーザー名・商品名・数量・合計金額を取得するSQLを書く
SELECT o.order_date,
       u.name,
       p.product_name,
       oi.quantity,
       (oi.quantity * p.price) AS total_price
FROM orders o
JOIN users u ON o.user_id = u.id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;

-- 設問15. 最も多く購入された商品を取得するSQLを書く
SELECT p.product_name
FROM products p
JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.id, p.product_name
ORDER BY SUM(oi.quantity) DESC
LIMIT 1;

-- 設問16. 各月の注文件数を取得するSQLを書く
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       COUNT(id) AS order_count
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m');

-- 設問17. 注文のない商品を取得するSQLを書く
SELECT p.*
FROM products p
LEFT JOIN order_items oi
ON p.id = oi.product_id
WHERE oi.id IS NULL;

-- 設問18. order_items.product_id にインデックスを追加するSQLを書く
CREATE INDEX idx_order_items_product_id
ON order_items(product_id);

-- 設問19. ユーザーごとの平均注文金額を取得するSQLを書く
SELECT u.name,
       AVG(order_total.total_amount) AS average_amount
FROM users u
JOIN (
    SELECT o.id,
           o.user_id,
           SUM(oi.quantity * p.price) AS total_amount
    FROM orders o
    JOIN order_items oi ON o.id = oi.order_id
    JOIN products p ON oi.product_id = p.id
    GROUP BY o.id, o.user_id
) order_total
ON u.id = order_total.user_id
GROUP BY u.id, u.name;

-- 設問20. 各ユーザーの最新注文日を取得するSQLを書く
SELECT u.name,
       MAX(o.order_date) AS latest_order_date
FROM users u
JOIN orders o
ON u.id = o.user_id
GROUP BY u.id, u.name;

-- 設問21. 新規ユーザー「中村愛」を追加するSQLを書く
INSERT INTO users (name, age, gender, created_at)
VALUES ('中村愛', 25, 'female', '2025-06-01');

-- 設問22. 商品「エアコン」を追加するSQLを書く
INSERT INTO products (product_name, price)
VALUES ('エアコン', 60000);

-- 設問23. ユーザーID1の新しい注文を追加するSQLを書く
INSERT INTO orders (id, user_id, order_date)
VALUES (10, 1, '2025-06-10');

-- 設問24. 注文ID10にエアコンを追加するSQLを書く
INSERT INTO order_items (order_id, product_id, quantity)
VALUES (10, 6, 1);

-- 設問25. 「田中美咲」の年齢を24歳に更新するSQLを書く
UPDATE users
SET age = 24
WHERE name = '田中美咲';

-- 設問26. 全商品の価格を10%値上げするSQLを書く
UPDATE products
SET price = price * 1.1;

-- 設問27. 2024年5月以前の注文日を更新するSQLを書く
UPDATE orders
SET order_date = '2024-05-01'
WHERE order_date < '2024-05-01';

-- 設問28. 「高橋健一」のユーザー情報を削除するSQLを書く
DELETE FROM users
WHERE name = '高橋健一';

-- 設問29. 注文ID5の明細を削除するSQLを書く
DELETE FROM order_items
WHERE order_id = 5;

-- 設問30. 一度も注文されたことのない商品を削除するSQLを書く
DELETE FROM products
WHERE id NOT IN (
    SELECT DISTINCT product_id
    FROM order_items
);

--
-- ダンプしたテーブルのインデックス
--

--
-- テーブルのインデックス `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- テーブルのインデックス `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `idx_order_items_product_id` (`product_id`);

--
-- テーブルのインデックス `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- テーブルのインデックス `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- ダンプしたテーブルの制約
--

--
-- テーブルの制約 `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- テーブルの制約 `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
```
