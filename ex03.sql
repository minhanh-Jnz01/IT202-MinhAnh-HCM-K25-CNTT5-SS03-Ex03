use customer;

create table customers (
customerId int primary key auto_increment,
fullname varchar(100),
email varchar(100),
city varchar(50),
lastPurchaseData date,
status varchar(20),
gender varchar(10),
dateOfBirth date,
points int,
address varchar(255)
) engine=InnoDB default charset=utf8mb4;

INSERT INTO CUSTOMERS (FullName, Email, City, lastPurchaseData, Status) VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'), -- Mới mua hàng
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'), -- Lỗi: Không có email
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'), -- Lỗi: Tài khoản bị khóa
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');

SELECT fullname, email
FROM customers
WHERE city = 'Hà Nội'
  AND status = 'Active'
  AND email IS NOT NULL
  AND lastPurchaseData <= DATE_SUB('2026-04-01', INTERVAL 6 MONTH);

-- Output chỉ cần 2 cột là fullname và email vì mục tiêu chỉ là gửi email marketing, không cần dữ liệu phụ khác.
-- Dùng SELECT * là sai vì nó lấy toàn bộ cột trong bảng. Với bảng lớn (hàng triệu dòng), điều này gây tốn I/O, 
-- tăng bộ nhớ, tăng băng thông truyền dữ liệu và làm giảm hiệu năng do không tận dụng được tối ưu như index chỉ 
-- theo cột cần thiết. Đây là nguyên nhân gây nghẽn hệ thống.
-- Logic WHERE gồm: lọc khách ở Hà Nội (city = 'Hà Nội'), chỉ tài khoản hoạt động (status = 'Active'), 
-- email phải khác NULL (email IS NOT NULL) và khách đã không mua hàng hơn 6 tháng tính từ 01/04/2026 
-- (lastPurchaseData <= DATE_SUB('2026-04-01', INTERVAL 6 MONTH)).