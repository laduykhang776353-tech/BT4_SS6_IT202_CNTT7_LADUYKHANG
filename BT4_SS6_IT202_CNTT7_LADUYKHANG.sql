-- CÁCH 1 - LỌC TRỄ 
SELECT 
    hotel_id
FROM Bookings
GROUP BY hotel_id
HAVING 
    SUM(CASE WHEN status = 'COMPLETED' THEN 1 ELSE 0 END) >= 50
    AND AVG(CASE WHEN status = 'COMPLETED' THEN total_price END) > 3000000;
    
-- CÁCH 2 - LỌC SỚM
SELECT 
    hotel_id
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50
    AND AVG(total_price) > 3000000;
    
-- SO SÁNH
-- Cách 1 (Lọc trễ)
-- Database phải: đọc toàn bộ bảng
-- group cả đơn FAILED / CANCELLED / ERROR
-- Sau đó: mới loại bỏ bằng HAVING
-- Hệ quả:
-- CPU: phải tính toán aggregate trên dữ liệu không cần thiết
-- RAM: phải giữ nhiều group trung gian hơn
-- Disk I/O: đọc nhiều dữ liệu hơn
-- → cực kỳ tốn tài nguyên nếu bảng lớn (hàng triệu dòng)

-- Cách 2 (lọc sớm)
-- WHERE status = 'COMPLETED': giảm mạnh số dòng trước khi GROUP BY

-- Hệ quả:
-- CPU: ít phép tính hơn
-- RAM: ít dữ liệu cần giữ để group
-- I/O: đọc ít hơn
-- → nhanh và scalable hơn rõ rệt

-- Câu lệnh sql chuẩn
SELECT hotel_id
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(*) >= 50 AND AVG(total_price) > 3000000;
