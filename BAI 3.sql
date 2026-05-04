-- =========================================================
-- 🎯 BÀI TOÁN (YÊU CẦU TỪ GIÁM ĐỐC)
-- Lấy danh sách Tên và Email của khách hàng:
--  + Sống ở Hà Nội
--  + Không mua hàng hơn 6 tháng (tính từ 01/04/2026 về trước)
--  → Dùng để gửi email kích cầu
--
-- ⚠️ BẪY DỮ LIỆU (CẦN LOẠI BỎ)
--  + Khách hàng không có Email (Email IS NULL) → hệ thống gửi mail sẽ lỗi
--  + Tài khoản bị khóa (Status = 'Locked') → không hợp lệ
--
-- =========================================================
-- 📥 INPUT
--  + Bảng: CUSTOMERS
--  + Các cột liên quan:
--      FullName, Email, City, LastPurchaseDate, Status
--
-- 📤 OUTPUT
--  + Chỉ cần:
--      FullName, Email
--
-- ❌ TẠI SAO KHÔNG DÙNG SELECT *
--  + Bảng có hàng triệu bản ghi, nhiều cột
--  + SELECT * sẽ:
--      - Tốn RAM và I/O
--      - Làm chậm query
--      - Gây nghẽn hệ thống khi xử lý lớn
--  → Chỉ select đúng cột cần thiết
--
-- =========================================================
-- 🧠 LOGIC XỬ LÝ
-- 1. Lọc khách hàng ở Hà Nội
-- 2. Lọc khách không mua hàng > 6 tháng:
--      01/04/2026 - 6 tháng = 01/10/2025
--      → LastPurchaseDate < '2025-10-01'
-- 3. Loại bỏ Email NULL
-- 4. Chỉ lấy tài khoản đang hoạt động
-- =========================================================


SELECT 
    FullName,   -- Tên khách hàng
    Email       -- Email để gửi mail
FROM CUSTOMERS
WHERE 
    City = 'Hà Nội'                          -- Khách ở Hà Nội
    AND LastPurchaseDate < '2025-10-01'      -- Không mua > 6 tháng
    AND Email IS NOT NULL                    -- Có email hợp lệ
    AND Status = 'Active';                   -- Tài khoản hoạt động
