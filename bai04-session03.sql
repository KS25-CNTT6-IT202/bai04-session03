-- 1. Thiết lập môi trường an toàn
SET SQL_SAFE_UPDATES = 0;

-- 2. Thực hiện Soft Delete: Đánh dấu các đơn hàng đã hủy
UPDATE ORDERS 
SET IsDeleted = 1 
WHERE Status = 'Canceled';

-- 3. Tối ưu hiệu suất: Đánh Index trên cột IsDeleted và Status
-- Giúp hệ thống bỏ qua các đơn hàng đã xóa mà không cần quét toàn bảng
CREATE INDEX idx_orders_active ON ORDERS(IsDeleted, Status);

-- 4. Bật lại chế độ an toàn
SET SQL_SAFE_UPDATES = 1;

-- 5. Truy vấn kiểm tra: Chỉ lấy các đơn hàng "Sống" cho hệ thống bán hàng
SELECT * FROM ORDERS 
WHERE IsDeleted = 0 AND Status = 'Completed';