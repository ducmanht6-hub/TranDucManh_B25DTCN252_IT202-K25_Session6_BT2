CREATE DATABASE hotel;
USE hotel;

CREATE TABLE Rooms (
    id INT PRIMARY KEY,
    hotel_id INT,
    room_name VARCHAR(100),
    price_per_night DECIMAL(10,2)
);

INSERT INTO Rooms (id, hotel_id, room_name, price_per_night) VALUES
(1, 1, 'Standard', 500000),
(2, 1, 'Deluxe', 800000),
(3, 1, 'Suite', 1200000),
(4, 2, 'Standard', 400000),
(5, 2, 'Deluxe', 700000),
(6, 2, 'Suite', 1500000),
(7, 3, 'Single', 300000),
(8, 3, 'Double', 450000),
(9, 3, 'Family', 900000),
(10, 4, 'Budget', 350000),
(11, 4, 'Standard', 350000),
(12, 4, 'VIP', 1000000);

-- Code query chuẩn 
SELECT 
    hotel_id,
    MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;

-- Query đề bài
SELECT hotel_id, room_name, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;

-- Trong SQL (đặc biệt là MySQL 8 với ONLY_FULL_GROUP_BY), quy tắc là:
-- Mỗi cột trong SELECT phải:
-- Hoặc nằm trong GROUP BY
-- Hoặc là kết quả của hàm tổng hợp (MIN, MAX, SUM, …)

-- Khi bạn GROUP BY hotel_id, bạn đang gom nhiều dòng lại thành 1 dòng duy nhất cho mỗi khách sạn.

-- Sau khi group:
-- hotel_id = 1 → chỉ còn 1 dòng
-- MIN(price) = 1,000 ✅ rõ ràng
-- Nhưng room_name là gì?

-- Kết quả
-- Không có câu trả lời duy nhất → mơ hồ (non-deterministic)
-- MySQL strict mode cấm luôn để tránh bug logic