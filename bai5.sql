-- Để khắc phục "thảm họa" này, chúng ta có hai cách tiếp cận phổ biến và an toàn hơn:
-- Cách 1: Dùng NOT EXISTS (Được khuyên dùng cho Subquery). NOT EXISTS xử lý NULL cực tốt vì nó chỉ quan tâm đến việc "có dòng nào khớp không" chứ không so sánh trực tiếp với giá trị NULL.
-- Cách 2: Dùng LEFT JOIN và lọc IS NULL. Chúng ta kết nối bảng Rooms với bảng Bookings. Những phòng nào không có lượt đặt sẽ có các cột bên bảng Bookings là NULL.

SELECT 
    r.room_id, 
    r.room_name
FROM Rooms AS r
LEFT JOIN Bookings AS b ON r.room_id = b.room_id
WHERE b.room_id IS NULL; -- Những phòng không xuất hiện trong Bookings sẽ bị NULL ở đây