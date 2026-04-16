SET SQL_SAFE_UPDATES = 0;
USE B4;
DROP TABLE IF EXISTS ORDERS;
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName NVARCHAR(100), 
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
    IsDeleted BIT DEFAULT 0 -- 0 là chưa xóa, 1 là đã xóa (ẩn đi)
);
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) 
VALUES 
    (N'Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
    (N'Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'), 
    (N'Trần Thị B', '2023-05-20', 300000, 'Canceled'),           
    (N'Lê Văn C', '2024-01-05', 850000, 'Completed');


-- 3. THỰC HIỆN GIẢI PHÁP: Cập nhật cột IsDeleted
-- Những đơn hàng bị hủy (Canceled) sẽ được đánh dấu là đã xóa (IsDeleted = 1)
UPDATE ORDERS 
SET IsDeleted = 1 
WHERE Status = 'Canceled';
-- Truy vấn cho ứng dụng bán hàng (Không thấy đơn hủy)
-- Chúng ta chỉ lấy những dòng có IsDeleted = 0
SELECT * FROM ORDERS WHERE IsDeleted = 0;

-- Truy vấn cho Kế toán (Vẫn thấy đơn hủy để đối soát)
-- Kế toán có thể xem tất cả đơn bị hủy dù đã bị ẩn khỏi ứng dụng
SELECT * FROM ORDERS WHERE Status = 'Canceled';