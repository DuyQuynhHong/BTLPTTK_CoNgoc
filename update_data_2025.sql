-- Thêm dữ liệu test cho năm 2025
USE pttk_1;

-- BẠN ĐÃ THÊM 4 HÓA ĐƠN MỚI (ID: 5,6,7,8) VÀO tblSalesInvoice
-- BÂY GIỜ CẦN THÊM CHI TIẾT HÓA ĐƠN VÀO tblSalesInvoiceDetail

-- Thêm chi tiết hóa đơn cho các hóa đơn mới
-- Cấu trúc: (ID, Soluong, tblSalesInvoiceID, tblSoldProductID)
-- tblSalesInvoiceID: ID hóa đơn từ tblSalesInvoice
-- tblSoldProductID: ID sản phẩm từ tblSoldProduct (1-5)

INSERT INTO `tblSalesInvoiceDetail` (`ID`, `Soluong`, `tblSalesInvoiceID`, `tblSoldProductID`) VALUES
-- Hóa đơn 5 (2025-10-06): bán 2 sản phẩm Laptop LENOVO (ID=1, giá 12000)
(7, 2, 5, 1),

-- Hóa đơn 6 (2025-10-05): bán 2 sản phẩm Tivi SONY (ID=2, giá 10000)
(8, 2, 6, 2),

-- Hóa đơn 7 (2025-10-04): bán 1 Điều hòa (ID=3, giá 8000) + 1 Laptop ASUS (ID=4, giá 6000)
(9, 1, 7, 3),
(10, 1, 7, 4),

-- Hóa đơn 8 (2025-10-03): bán 1 Laptop ASUS (ID=4, giá 6000) + 1 Máy giặt LG (ID=5, giá 11000)
(11, 1, 8, 4),
(12, 1, 8, 5);

-- KIỂM TRA TỔNG TIỀN CÓ KHỚP KHÔNG:
-- Hóa đơn 5: 2 x 12000 = 24000 ✓
-- Hóa đơn 6: 2 x 10000 = 20000 ✓
-- Hóa đơn 7: 1 x 8000 + 1 x 6000 = 14000 ✓
-- Hóa đơn 8: 1 x 6000 + 1 x 11000 = 17000 ✓
