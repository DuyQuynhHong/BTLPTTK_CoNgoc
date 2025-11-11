-- ============================================================
-- Script thêm 40 sản phẩm mới và giao dịch tháng 9/2025
-- Khách hàng mới + hóa đơn rải rác
-- ============================================================

USE pttk_1;

-- ============================================================
-- 1. THÊM KHÁCH HÀNG MỚI
-- ============================================================
INSERT INTO `tblCustomer` (`ID`, `Ten`, `Tendangnhap`, `Matkhau`, `Diachi`, `Email`, `Sodienthoai`, `Ghichu`) VALUES
(4, 'Tran Van Minh', 'vanminh', '123', 'Ha Dong, Ha Noi', 'tranvanminh@gmail.com', '0912345678', 'Khach hang thuong xuyen'),
(5, 'Pham Thi Lan', 'thilan', '123', 'Cau Giay, Ha Noi', 'phamthilan@gmail.com', '0923456789', 'Khach VIP'),
(6, 'Hoang Duc Anh', 'ducanh', '123', 'Dong Da, Ha Noi', 'hoangducanh@gmail.com', '0934567890', 'Khach doanh nghiep'),
(7, 'Vu Thi Huong', 'thihuong', '123', 'Thanh Xuan, Ha Noi', 'vuthihuong@gmail.com', '0945678901', 'Khach moi'),
(8, 'Doan Quoc Khanh', 'quockhanh', '123', 'Long Bien, Ha Noi', 'doanquockhanh@gmail.com', '0956789012', 'Khach hang than thiet');

-- ============================================================
-- 2. THÊM 40 SẢN PHẨM MỚI (ID: 56-95)
-- ============================================================
INSERT INTO `tblProduct` (`ID`, `Ten`, `Xuatxu`, `Mota`) VALUES
(56, 'ASUS ROG Strix G16', 'Trung Quoc', 'Laptop gaming cao cap'),
(57, 'MSI Katana 15', 'Trung Quoc', 'Laptop gaming gia re'),
(58, 'HP Envy 13', 'My', 'Laptop mong nhe'),
(59, 'Lenovo ThinkPad X1', 'Trung Quoc', 'Laptop doanh nhan'),
(60, 'Acer Predator Helios', 'Dai Loan', 'Laptop gaming'),
(61, 'Razer Blade 15', 'My', 'Laptop gaming cao cap'),
(62, 'Microsoft Surface Laptop', 'My', 'Laptop 2-in-1'),
(63, 'Huawei MateBook X Pro', 'Trung Quoc', 'Laptop cao cap'),
(64, 'Xiaomi Mi Notebook', 'Trung Quoc', 'Laptop gia re'),
(65, 'LG Gram 17', 'Han Quoc', 'Laptop sieu nhe'),
(66, 'Samsung Galaxy Book3', 'Han Quoc', 'Laptop Windows'),
(67, 'OnePlus 11', 'Trung Quoc', 'Smartphone 5G'),
(68, 'Xiaomi 13 Pro', 'Trung Quoc', 'Flagship killer'),
(69, 'Oppo Find X6', 'Trung Quoc', 'Camera phone'),
(70, 'Vivo X90 Pro', 'Trung Quoc', 'Smartphone chup anh'),
(71, 'Google Pixel 8 Pro', 'My', 'Android goc'),
(72, 'Nothing Phone 2', 'Anh', 'Smartphone doc dao'),
(73, 'Asus ROG Phone 7', 'Trung Quoc', 'Gaming phone'),
(74, 'Sony Xperia 1 V', 'Nhat Ban', 'Smartphone cao cap'),
(75, 'Motorola Edge 40', 'My', 'Mid-range phone'),
(76, 'Realme GT 3', 'Trung Quoc', 'Smartphone gia re'),
(77, 'Beats Studio Pro', 'My', 'Tai nghe over-ear'),
(78, 'Sennheiser Momentum 4', 'Duc', 'Tai nghe audiophile'),
(79, 'Jabra Elite 85t', 'Dan Mach', 'Tai nghe true wireless'),
(80, 'Samsung Galaxy Buds2 Pro', 'Han Quoc', 'Earbuds cao cap'),
(81, 'Apple Magic Keyboard', 'My', 'Ban phim cho iPad'),
(82, 'Logitech G Pro X', 'Thuy Si', 'Ban phim gaming'),
(83, 'Corsair K70 RGB', 'My', 'Ban phim co gaming'),
(84, 'Razer DeathAdder V3', 'My', 'Chuot gaming'),
(85, 'SteelSeries Rival 5', 'Dan Mach', 'Chuot da nang'),
(86, 'ASUS ROG Swift PG27', 'Trung Quoc', 'Man hinh gaming 240Hz'),
(87, 'Dell UltraSharp U2723', 'My', 'Man hinh 4K professional'),
(88, 'BenQ SW270C', 'Dai Loan', 'Man hinh do hoa'),
(89, 'ViewSonic Elite XG270', 'My', 'Man hinh gaming'),
(90, 'Garmin Fenix 7', 'My', 'Smartwatch the thao'),
(91, 'Fitbit Sense 2', 'My', 'Smartwatch suc khoe'),
(92, 'Amazfit GTR 4', 'Trung Quoc', 'Smartwatch gia re'),
(93, 'Huawei Watch GT 3', 'Trung Quoc', 'Smartwatch pin lau'),
(94, 'Withings ScanWatch', 'Phap', 'Hybrid smartwatch'),
(95, 'Casio G-Shock GBD-200', 'Nhat Ban', 'Dong ho the thao');

-- ============================================================
-- 3. THÊM DỮ LIỆU tblSoldProduct (ID: 56-95)
-- ============================================================
INSERT INTO `tblSoldProduct` (`ID`, `tblProductID`, `Giaban`, `Soluong`) VALUES
(56, 56, 38000000, 6),
(57, 57, 25000000, 10),
(58, 58, 28000000, 8),
(59, 59, 42000000, 5),
(60, 60, 35000000, 7),
(61, 61, 55000000, 3),
(62, 62, 32000000, 6),
(63, 63, 38000000, 4),
(64, 64, 18000000, 12),
(65, 65, 35000000, 5),
(66, 66, 28000000, 7),
(67, 67, 17000000, 15),
(68, 68, 18000000, 12),
(69, 69, 20000000, 10),
(70, 70, 22000000, 8),
(71, 71, 24000000, 9),
(72, 72, 15000000, 11),
(73, 73, 23000000, 6),
(74, 74, 30000000, 4),
(75, 75, 12000000, 14),
(76, 76, 9000000, 18),
(77, 77, 8500000, 12),
(78, 78, 12000000, 8),
(79, 79, 6500000, 15),
(80, 80, 5500000, 16),
(81, 81, 7500000, 10),
(82, 82, 4500000, 14),
(83, 83, 5000000, 12),
(84, 84, 2800000, 20),
(85, 85, 3200000, 18),
(86, 86, 18000000, 5),
(87, 87, 15000000, 6),
(88, 88, 20000000, 4),
(89, 89, 12000000, 7),
(90, 90, 16000000, 8),
(91, 91, 7500000, 10),
(92, 92, 4500000, 15),
(93, 93, 6000000, 12),
(94, 94, 9500000, 8),
(95, 95, 4800000, 14);

-- ============================================================
-- 4. THÊM HÓA ĐƠN BÁN HÀNG THÁNG 9/2025 (Rải rác trong tháng)
-- ============================================================
INSERT INTO `tblSalesInvoice` (`ID`, `Ngayban`, `Tongtien`, `Trangthai`, `tblEmployeeID`, `tblCustomerID`, `tblDeliveryEmployeeID`) VALUES
(38, '2025-09-01', 76000000, 'Hoan thanh', 2, 4, 1),
(39, '2025-09-02', 50000000, 'Hoan thanh', 2, 5, 2),
(40, '2025-09-03', 84000000, 'Hoan thanh', 2, 6, 1),
(41, '2025-09-05', 42000000, 'Hoan thanh', 2, 7, 2),
(42, '2025-09-06', 91000000, 'Hoan thanh', 2, 8, 1),
(43, '2025-09-07', 36000000, 'Hoan thanh', 2, 4, 2),
(44, '2025-09-09', 68000000, 'Hoan thanh', 2, 5, 1),
(45, '2025-09-10', 55000000, 'Hoan thanh', 2, 6, 2),
(46, '2025-09-11', 73000000, 'Hoan thanh', 2, 7, 1),
(47, '2025-09-13', 48000000, 'Hoan thanh', 2, 8, 2),
(48, '2025-09-14', 95000000, 'Hoan thanh', 2, 4, 1),
(49, '2025-09-15', 39000000, 'Hoan thanh', 2, 5, 2),
(50, '2025-09-17', 62000000, 'Hoan thanh', 2, 6, 1),
(51, '2025-09-18', 81000000, 'Hoan thanh', 2, 7, 2),
(52, '2025-09-19', 44000000, 'Hoan thanh', 2, 8, 1),
(53, '2025-09-21', 70000000, 'Hoan thanh', 2, 4, 2),
(54, '2025-09-22', 58000000, 'Hoan thanh', 2, 5, 1),
(55, '2025-09-23', 87000000, 'Hoan thanh', 2, 6, 2),
(56, '2025-09-25', 41000000, 'Hoan thanh', 2, 7, 1),
(57, '2025-09-26', 76000000, 'Hoan thanh', 2, 8, 2),
(58, '2025-09-27', 52000000, 'Hoan thanh', 2, 4, 1),
(59, '2025-09-28', 89000000, 'Hoan thanh', 2, 5, 2),
(60, '2025-09-29', 47000000, 'Hoan thanh', 2, 6, 1),
(61, '2025-09-30', 65000000, 'Hoan thanh', 2, 7, 2);

-- ============================================================
-- 5. THÊM CHI TIẾT HÓA ĐƠN
-- ============================================================
INSERT INTO `tblSalesInvoiceDetail` (`ID`, `Soluong`, `tblSalesInvoiceID`, `tblSoldProductID`) VALUES
-- Hóa đơn 38 (01/09): ASUS ROG x2
(67, 2, 38, 56),
-- Hóa đơn 39 (02/09): MSI Katana x2
(68, 2, 39, 57),
-- Hóa đơn 40 (03/09): HP Envy x3
(69, 3, 40, 58),
-- Hóa đơn 41 (05/09): ThinkPad
(70, 1, 41, 59),
-- Hóa đơn 42 (06/09): Acer Predator x2 + OnePlus
(71, 2, 42, 60),
(72, 1, 42, 67),
-- Hóa đơn 43 (07/09): Razer Blade + Xiaomi Mi x2
(73, 1, 43, 61),
(74, 2, 43, 64),
-- Hóa đơn 44 (09/09): Surface x2 + Huawei
(75, 2, 44, 62),
(76, 1, 44, 63),
-- Hóa đơn 45 (10/09): LG Gram + Samsung Book
(77, 1, 45, 65),
(78, 1, 45, 66),
-- Hóa đơn 46 (11/09): Xiaomi 13 Pro x2 + Oppo Find
(79, 2, 46, 68),
(80, 1, 46, 69),
-- Hóa đơn 47 (13/09): Vivo X90 x2 + Pixel 8
(81, 2, 47, 70),
(82, 1, 47, 71),
-- Hóa đơn 48 (14/09): Nothing Phone x3 + ROG Phone x2
(83, 3, 48, 72),
(84, 2, 48, 73),
-- Hóa đơn 49 (15/09): Sony Xperia + Motorola x2
(85, 1, 49, 74),
(86, 2, 49, 75),
-- Hóa đơn 50 (17/09): Realme x4 + Beats x2
(87, 4, 50, 76),
(88, 2, 50, 77),
-- Hóa đơn 51 (18/09): Sennheiser x3 + Jabra x4
(89, 3, 51, 78),
(90, 4, 51, 79),
-- Hóa đơn 52 (19/09): Galaxy Buds x5 + Magic Keyboard
(91, 5, 52, 80),
(92, 1, 52, 81),
-- Hóa đơn 53 (21/09): Logitech G Pro x4 + Corsair x3
(93, 4, 53, 82),
(94, 3, 53, 83),
-- Hóa đơn 54 (22/09): DeathAdder x8 + Rival x6
(95, 8, 54, 84),
(96, 6, 54, 85),
-- Hóa đơn 55 (23/09): ASUS Swift x2 + Dell UltraSharp x3
(97, 2, 55, 86),
(98, 3, 55, 87),
-- Hóa đơn 56 (25/09): BenQ x2 + ViewSonic
(99, 2, 56, 88),
(100, 1, 56, 89),
-- Hóa đơn 57 (26/09): Garmin x2 + Fitbit x3
(101, 2, 57, 90),
(102, 3, 57, 91),
-- Hóa đơn 58 (27/09): Amazfit x4 + Huawei Watch x3
(103, 4, 58, 92),
(104, 3, 58, 93),
-- Hóa đơn 59 (28/09): Withings x5 + G-Shock x4
(105, 5, 59, 94),
(106, 4, 59, 95),
-- Hóa đơn 60 (29/09): OnePlus x3 + Xiaomi 13 x2
(107, 3, 60, 67),
(108, 2, 60, 68),
-- Hóa đơn 61 (30/09): ASUS ROG + MSI Katana x2
(109, 1, 61, 56),
(110, 2, 61, 57);

-- ============================================================
-- KẾT THÚC - Đã thêm:
-- - 5 khách hàng mới (ID 4-8)
-- - 40 sản phẩm mới (ID 56-95)
-- - 40 bản ghi tblSoldProduct
-- - 24 hóa đơn tháng 9/2025
-- - 44 chi tiết hóa đơn
-- ============================================================
