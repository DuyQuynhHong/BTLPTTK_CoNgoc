-- ============================================================
-- Script thêm 50 mặt hàng mới và giao dịch mua bán
-- Từ 01/10/2025 đến 11/11/2025
-- ============================================================

USE pttk_1;

-- ============================================================
-- 1. THÊM 50 SẢN PHẨM MỚI (ID: 6-55)
-- ============================================================
INSERT INTO `tblProduct` (`ID`, `Ten`, `Xuatxu`, `Mota`) VALUES
(6, 'iPhone 15 Pro Max', 'My', 'Smartphone cao cap'),
(7, 'Samsung Galaxy S24 Ultra', 'Han Quoc', 'Smartphone flagship'),
(8, 'MacBook Pro M3', 'My', 'Laptop chuyen nghiep'),
(9, 'Dell XPS 15', 'My', 'Laptop van phong'),
(10, 'Sony WH-1000XM5', 'Nhat Ban', 'Tai nghe chong on'),
(11, 'AirPods Pro 2', 'My', 'Tai nghe khong day'),
(12, 'iPad Air M2', 'My', 'May tinh bang'),
(13, 'Samsung Tab S9', 'Han Quoc', 'May tinh bang Android'),
(14, 'Canon EOS R6', 'Nhat Ban', 'May anh khong guong lat'),
(15, 'Sony A7 IV', 'Nhat Ban', 'May anh full-frame'),
(16, 'GoPro Hero 12', 'My', 'Camera hanh trinh'),
(17, 'DJI Mini 4 Pro', 'Trung Quoc', 'Flycam compact'),
(18, 'Nintendo Switch OLED', 'Nhat Ban', 'May choi game cam tay'),
(19, 'PlayStation 5 Slim', 'Nhat Ban', 'May choi game console'),
(20, 'Xbox Series X', 'My', 'May choi game Microsoft'),
(21, 'Logitech MX Master 3S', 'Thuy Si', 'Chuot khong day'),
(22, 'Keychron K8 Pro', 'Trung Quoc', 'Ban phim co'),
(23, 'LG UltraWide 34inch', 'Han Quoc', 'Man hinh sieu rong'),
(24, 'Samsung Odyssey G9', 'Han Quoc', 'Man hinh gaming'),
(25, 'Apple Watch Series 9', 'My', 'Dong ho thong minh'),
(26, 'Samsung Galaxy Watch 6', 'Han Quoc', 'Smartwatch Android'),
(27, 'Dyson V15 Detect', 'Singapore', 'May hut bui khong day'),
(28, 'Xiaomi Robot Vacuum S10', 'Trung Quoc', 'Robot hut bui'),
(29, 'Philips Air Fryer XXL', 'Ha Lan', 'Noi chien khong dau'),
(30, 'Tefal Cook4Me', 'Phap', 'Noi ap suat dien tu'),
(31, 'Breville Barista Express', 'Uc', 'May pha ca phe'),
(32, 'Nespresso Vertuo', 'Thuy Si', 'May pha ca phe capsule'),
(33, 'Bose SoundLink Revolve+', 'My', 'Loa Bluetooth'),
(34, 'JBL Charge 5', 'My', 'Loa di dong chong nuoc'),
(35, 'Sonos Beam Gen 2', 'My', 'Loa soundbar'),
(36, 'Samsung The Frame 55inch', 'Han Quoc', 'Smart TV khung tranh'),
(37, 'LG OLED C3 65inch', 'Han Quoc', 'TV OLED cao cap'),
(38, 'Philips Hue Starter Kit', 'Ha Lan', 'Bo den thong minh'),
(39, 'Ring Video Doorbell Pro', 'My', 'Chuong cua video'),
(40, 'Nest Learning Thermostat', 'My', 'Dieu khien nhiet do'),
(41, 'Ecobee SmartThermostat', 'Canada', 'Thermostat thong minh'),
(42, 'Anker PowerCore 26800', 'Trung Quoc', 'Pin sac du phong'),
(43, 'RAVPower 60W GaN', 'Trung Quoc', 'Sac nhanh da cong'),
(44, 'SanDisk Extreme Pro 1TB', 'My', 'O cung SSD di dong'),
(45, 'WD My Passport 5TB', 'My', 'O cung HDD di dong'),
(46, 'Seagate Backup Plus 4TB', 'My', 'O cung luu tru'),
(47, 'TP-Link Archer AX6000', 'Trung Quoc', 'Router WiFi 6'),
(48, 'Netgear Nighthawk AX12', 'My', 'Router gaming'),
(49, 'Google Nest WiFi Pro', 'My', 'He thong WiFi Mesh'),
(50, 'Amazon Echo Dot 5', 'My', 'Loa thong minh Alexa'),
(51, 'Google Nest Mini', 'My', 'Loa Google Assistant'),
(52, 'HomePod mini', 'My', 'Loa Apple'),
(53, 'Kindle Paperwhite', 'My', 'May doc sach dien tu'),
(54, 'Kobo Libra 2', 'Canada', 'E-reader'),
(55, 'reMarkable 2', 'Na Uy', 'May tinh bang ghi chu');

-- ============================================================
-- 2. THÊM DỮ LIỆU tblSoldProduct (ID: 6-55)
-- ============================================================
INSERT INTO `tblSoldProduct` (`ID`, `tblProductID`, `Giaban`, `Soluong`) VALUES
(6, 6, 32000000, 10),
(7, 7, 28000000, 8),
(8, 8, 45000000, 5),
(9, 9, 35000000, 7),
(10, 10, 9000000, 15),
(11, 11, 6500000, 12),
(12, 12, 18000000, 9),
(13, 13, 15000000, 6),
(14, 14, 55000000, 3),
(15, 15, 60000000, 2),
(16, 16, 12000000, 8),
(17, 17, 22000000, 4),
(18, 18, 9500000, 10),
(19, 19, 13000000, 6),
(20, 20, 14000000, 5),
(21, 21, 2500000, 20),
(22, 22, 3500000, 15),
(23, 23, 18000000, 5),
(24, 24, 35000000, 3),
(25, 25, 11000000, 12),
(26, 26, 9000000, 10),
(27, 27, 18000000, 6),
(28, 28, 12000000, 8),
(29, 29, 5500000, 12),
(30, 30, 4500000, 10),
(31, 31, 15000000, 5),
(32, 32, 8000000, 7),
(33, 33, 7500000, 9),
(34, 34, 4500000, 14),
(35, 35, 12000000, 6),
(36, 36, 28000000, 4),
(37, 37, 45000000, 3),
(38, 38, 5500000, 11),
(39, 39, 6500000, 8),
(40, 40, 7500000, 6),
(41, 41, 8500000, 5),
(42, 42, 1800000, 25),
(43, 43, 1200000, 30),
(44, 44, 8500000, 7),
(45, 45, 3500000, 12),
(46, 46, 2800000, 15),
(47, 47, 6500000, 8),
(48, 48, 9500000, 5),
(49, 49, 8500000, 6),
(50, 50, 1500000, 20),
(51, 51, 1200000, 22),
(52, 52, 2500000, 18),
(53, 53, 4500000, 10),
(54, 54, 5500000, 8),
(55, 55, 18000000, 4);

-- ============================================================
-- 3. THÊM HÓA ĐƠN BÁN HÀNG (Từ 01/10/2025 đến 11/11/2025)
-- ============================================================
INSERT INTO `tblSalesInvoice` (`ID`, `Ngayban`, `Tongtien`, `Trangthai`, `tblEmployeeID`, `tblCustomerID`, `tblDeliveryEmployeeID`) VALUES
-- Tháng 10/2025
(9, '2025-10-01', 32000000, 'Hoan thanh', 2, 1, 1),
(10, '2025-10-02', 56000000, 'Hoan thanh', 2, 2, 2),
(11, '2025-10-03', 45000000, 'Hoan thanh', 2, 3, 1),
(12, '2025-10-05', 70000000, 'Hoan thanh', 2, 1, 2),
(13, '2025-10-07', 25000000, 'Hoan thanh', 2, 2, 1),
(14, '2025-10-08', 38000000, 'Hoan thanh', 2, 3, 2),
(15, '2025-10-10', 92000000, 'Hoan thanh', 2, 1, 1),
(16, '2025-10-12', 27500000, 'Hoan thanh', 2, 2, 2),
(17, '2025-10-14', 54000000, 'Hoan thanh', 2, 3, 1),
(18, '2025-10-15', 120000000, 'Hoan thanh', 2, 1, 2),
(19, '2025-10-17', 33000000, 'Hoan thanh', 2, 2, 1),
(20, '2025-10-19', 41000000, 'Hoan thanh', 2, 3, 2),
(21, '2025-10-21', 76000000, 'Hoan thanh', 2, 1, 1),
(22, '2025-10-23', 29500000, 'Hoan thanh', 2, 2, 2),
(23, '2025-10-25', 63000000, 'Hoan thanh', 2, 3, 1),
(24, '2025-10-27', 48000000, 'Hoan thanh', 2, 1, 2),
(25, '2025-10-29', 87000000, 'Hoan thanh', 2, 2, 1),
(26, '2025-10-31', 35500000, 'Hoan thanh', 2, 3, 2),
-- Tháng 11/2025
(27, '2025-11-01', 52000000, 'Hoan thanh', 2, 1, 1),
(28, '2025-11-02', 96000000, 'Hoan thanh', 2, 2, 2),
(29, '2025-11-03', 43000000, 'Hoan thanh', 2, 3, 1),
(30, '2025-11-04', 68000000, 'Hoan thanh', 2, 1, 2),
(31, '2025-11-05', 31500000, 'Hoan thanh', 2, 2, 1),
(32, '2025-11-06', 74000000, 'Hoan thanh', 2, 3, 2),
(33, '2025-11-07', 55000000, 'Hoan thanh', 2, 1, 1),
(34, '2025-11-08', 89000000, 'Hoan thanh', 2, 2, 2),
(35, '2025-11-09', 37000000, 'Hoan thanh', 2, 3, 1),
(36, '2025-11-10', 62000000, 'Hoan thanh', 2, 1, 2),
(37, '2025-11-11', 45500000, 'Hoan thanh', 2, 2, 1);

-- ============================================================
-- 4. THÊM CHI TIẾT HÓA ĐƠN (tblSalesInvoiceDetail)
-- ============================================================
INSERT INTO `tblSalesInvoiceDetail` (`ID`, `Soluong`, `tblSalesInvoiceID`, `tblSoldProductID`) VALUES
-- Hóa đơn 9 (01/10): iPhone 15
(13, 1, 9, 6),
-- Hóa đơn 10 (02/10): Samsung S24 x2
(14, 2, 10, 7),
-- Hóa đơn 11 (03/10): MacBook Pro
(15, 1, 11, 8),
-- Hóa đơn 12 (05/10): Dell XPS x2
(16, 2, 12, 9),
-- Hóa đơn 13 (07/10): Sony WH-1000XM5 + AirPods Pro
(17, 1, 13, 10),
(18, 2, 13, 11),
-- Hóa đơn 14 (08/10): iPad Air x2 + Tab S9
(19, 2, 14, 12),
(20, 1, 14, 13),
-- Hóa đơn 15 (10/10): Canon R6 + Sony A7
(21, 1, 15, 14),
(22, 1, 15, 15),
-- Hóa đơn 16 (12/10): GoPro x2 + DJI Mini
(23, 2, 16, 16),
(24, 1, 16, 17),
-- Hóa đơn 17 (14/10): Nintendo Switch x2 + PS5 x2
(25, 2, 17, 18),
(26, 2, 17, 19),
-- Hóa đơn 18 (15/10): Xbox x2 + Samsung Odyssey x2
(27, 2, 18, 20),
(28, 2, 18, 24),
-- Hóa đơn 19 (17/10): Logitech MX x3 + Keychron x3
(29, 3, 19, 21),
(30, 3, 19, 22),
-- Hóa đơn 20 (19/10): LG UltraWide x2 + Apple Watch
(31, 2, 20, 23),
(32, 1, 20, 25),
-- Hóa đơn 21 (21/10): Samsung Watch x2 + Dyson x2
(33, 2, 21, 26),
(34, 2, 21, 27),
-- Hóa đơn 22 (23/10): Xiaomi Robot x2 + Philips Air Fryer
(35, 2, 22, 28),
(36, 1, 22, 29),
-- Hóa đơn 23 (25/10): Tefal x3 + Breville x2
(37, 3, 23, 30),
(38, 2, 23, 31),
-- Hóa đơn 24 (27/10): Nespresso x2 + Bose x4
(39, 2, 24, 32),
(40, 4, 24, 33),
-- Hóa đơn 25 (29/10): JBL x5 + Sonos x3
(41, 5, 25, 34),
(42, 3, 25, 35),
-- Hóa đơn 26 (31/10): Samsung Frame + Philips Hue x3
(43, 1, 26, 36),
(44, 3, 26, 38),
-- Hóa đơn 27 (01/11): LG OLED + Ring x2
(45, 1, 27, 37),
(46, 2, 27, 39),
-- Hóa đơn 28 (02/11): Nest x3 + Ecobee x3
(47, 3, 28, 40),
(48, 3, 28, 41),
-- Hóa đơn 29 (03/11): Anker x5 + RAVPower x10
(49, 5, 29, 42),
(50, 10, 29, 43),
-- Hóa đơn 30 (04/11): SanDisk x2 + WD x4
(51, 2, 30, 44),
(52, 4, 30, 45),
-- Hóa đơn 31 (05/11): Seagate x3 + TP-Link x2
(53, 3, 31, 46),
(54, 2, 31, 47),
-- Hóa đơn 32 (06/11): Netgear x2 + Google Nest WiFi x4
(55, 2, 32, 48),
(56, 4, 32, 49),
-- Hóa đơn 33 (07/11): Echo Dot x10 + Nest Mini x5
(57, 10, 33, 50),
(58, 5, 33, 51),
-- Hóa đơn 34 (08/11): HomePod x8 + Kindle x5
(59, 8, 34, 52),
(60, 5, 34, 53),
-- Hóa đơn 35 (09/11): Kobo x3 + reMarkable x2
(61, 3, 35, 54),
(62, 2, 35, 55),
-- Hóa đơn 36 (10/11): iPhone x2 + MacBook
(63, 2, 36, 6),
(64, 1, 36, 8),
-- Hóa đơn 37 (11/11): Samsung S24 + iPad Air
(65, 1, 37, 7),
(66, 1, 37, 12);

-- ============================================================
-- KẾT THÚC - Đã thêm:
-- - 50 sản phẩm mới (ID 6-55)
-- - 50 bản ghi tblSoldProduct
-- - 29 hóa đơn (từ 01/10 đến 11/11/2025)
-- - 54 chi tiết hóa đơn
-- ============================================================
