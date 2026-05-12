USE cntt8_session6;
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    room_id INT NOT NULL,
    booking_date DATE NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    total_price DECIMAL(15 , 2 ) NOT NULL CHECK (total_price >= 0),
    status VARCHAR(20) NOT NULL
);
INSERT INTO Bookings
(user_id, room_id, booking_date, check_in, check_out, total_price, status)
VALUES

(1, 101, '2026-05-01', '2026-05-10', '2026-05-12', 2000000, 'CANCELLED'),
(1, 102, '2026-05-02', '2026-05-11', '2026-05-13', 1800000, 'CANCELLED'),
(1, 103, '2026-05-03', '2026-05-12', '2026-05-14', 2200000, 'CANCELLED'),
(1, 104, '2026-05-04', '2026-05-13', '2026-05-15', 2500000, 'CANCELLED'),
(1, 111, '2026-05-11', '2026-05-20', '2026-05-22', 2000000, 'COMPLETED'),
(1, 112, '2026-05-12', '2026-05-21', '2026-05-23', 1800000, 'PENDING'),
(2, 201, '2026-05-01', '2026-05-10', '2026-05-12', 1500000, 'CANCELLED'),
(2, 202, '2026-05-02', '2026-05-11', '2026-05-13', 1600000, 'CANCELLED'),
(2, 206, '2026-05-06', '2026-05-15', '2026-05-17', 2000000, 'CANCELLED'),
(2, 207, '2026-05-07', '2026-05-16', '2026-05-18', 2100000, 'COMPLETED'),
(2, 208, '2026-05-08', '2026-05-17', '2026-05-19', 2200000, 'PENDING'),
(3, 301, '2026-05-01', '2026-05-10', '2026-05-12', 2500000, 'CANCELLED'),
(3, 302, '2026-05-02', '2026-05-11', '2026-05-13', 2600000, 'CANCELLED'),
(3, 303, '2026-05-03', '2026-05-12', '2026-05-14', 2700000, 'CANCELLED');
/*
- Ý tưởng:
lọc theo từng khách hàng (user_id) nên bắt buộc phải: GROUP BY user_id
ddếm tổng số booking:COUNT
đếm riêng số booking bị hủy : CASE WHEN status = 'CANCELLED'
*/
SELECT 
    user_id,
    count(booking_id),
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END)
FROM Bookings
GROUP BY user_id
HAVING count(booking_id) >= 10
AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;