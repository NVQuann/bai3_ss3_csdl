CREATE DATABASE customers_db;

use customers_db;

-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
CustomerID INT PRIMARY KEY AUTO_INCREMENT,
FullName VARCHAR(100),
Email VARCHAR(100),
City VARCHAR(50),
LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
`Status` VARCHAR(20), -- Trạng thái tài khoản (Active, Locked ... )
Gender VARCHAR(10),
Date0fBirth DATE,
Points INT,
Address VARCHAR(255)
);

-- 2. Dữ liệu mâu với các "Bay dữ liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, `Status`)
VALUES
(N'Nguyên Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'),
-- Khách tiềm năng (hơn 6 tháng)
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active' ),
-- Mới mua (loại)
(N'Le Văn C', NULL, N'Ha Noi', '2025-01-15', 'Active' ),
-- Loi: Không co Email
(N'Phạm Minh D', 'dpm@gmail.com', N'Ha Noi', '2024-12-01', 'Locked' ), --
-- Lôi: Tài khoản bị khóa
(N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active' );
-- Lôi: Sai thành phố

-- Phân tích logic:

-- Input:
-- Bảng: CUSTOMERS
-- Cột: Email, City, LastPurchaseDate, Status 

-- Ouput: FullName, Email 

-- Vì sao SELECT * là sai lầm
-- Vì bảng có hàng triệu bản ghi và hàng triệu cột mà lấy hết thì tốn RAM của máy tính, load chậm mà trong khi sếp chỉ cần 2 cột mà thôi
  
-- Thiết kế giải pháp: Lọc theo khu vực(city = 'Ha Noi'), Lọc theo thời gian, Lọc trạng thái, lọc dữ liệu hợp lệ

-- Triển khai code
select fullName, Email From CUSTOMERS
WHERE City = 'Hà Nội'
and LastPurchaseDate < '2025-10-01'
and Email is not null
and Email <> ''
and Status = 'Active';
  