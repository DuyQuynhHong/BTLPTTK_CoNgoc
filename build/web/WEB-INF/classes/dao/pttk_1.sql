
/**
 * Author:  duyng
 * Created: Oct 29, 2025
 */


SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `pttk_1`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tblSalesInvoiceDetail`
--

DROP TABLE IF EXISTS `tblSalesInvoiceDetail`;
CREATE TABLE IF NOT EXISTS `tblSalesInvoiceDetail` (
  `ID` int NOT NULL,
  `Soluong` int NOT NULL,
  `tblSalesInvoiceID` int NOT NULL,
  `tblSoldProductID` int NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `tblSalesInvoiceID` (`tblSalesInvoiceID`),
  KEY `tblSoldProductID` (`tblSoldProductID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `tblSalesInvoiceDetail`
--

INSERT INTO `tblSalesInvoiceDetail` (`ID`, `Soluong`, `tblSalesInvoiceID`, `tblSoldProductID`) VALUES
(1, 2, 1, 1),
(2, 2, 2, 2),
(3, 1, 3, 3),
(4, 1, 3, 4),
(5, 1, 4, 4),
(6, 1, 4, 5);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tblImportInvoiceDetail`
--

DROP TABLE IF EXISTS `tblImportInvoiceDetail`;
CREATE TABLE IF NOT EXISTS `tblImportInvoiceDetail` (
  `ID` int NOT NULL,
  `Soluong` int NOT NULL,
  `tblHoaDonNhapHang722ID` int NOT NULL,
  `tblMatHangNhap722ID` int NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `tblImportInvoiceID` (`tblImportInvoiceID`),
  KEY `tblImportedProductID` (`tblImportedProductID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tblSalesInvoice`
--

DROP TABLE IF EXISTS `tblSalesInvoice`;
CREATE TABLE IF NOT EXISTS `tblSalesInvoice` (
  `ID` int NOT NULL,
  `Ngayban` date NOT NULL,
  `Tongtien` float NOT NULL,
  `Trangthai` varchar(225) NOT NULL,
  `tblEmployeeID` int DEFAULT NULL,
  `tblCustomerID` int DEFAULT NULL,
  `tblDeliveryEmployeeID` int DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `tblEmployeeID` (`tblEmployeeID`),
  KEY `tblCustomerID` (`tblCustomerID`),
  KEY `tblDeliveryEmployeeID` (`tblDeliveryEmployeeID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `tblSalesInvoice`
--

INSERT INTO `tblSalesInvoice` (`ID`, `Ngayban`, `Tongtien`, `Trangthai`, `tblEmployeeID`, `tblCustomerID`, `tblDeliveryEmployeeID`) VALUES
(1, '2024-11-06', 24000, '', 2, 2, 1),
(2, '2024-11-05', 20000, '', 2, 3, 2),
(3, '2024-11-04', 14000, '', 2, 3, 1),
(4, '2024-11-03', 17000, '', 2, 3, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tblImportInvoice`
--

DROP TABLE IF EXISTS `tblImportInvoice`;
CREATE TABLE IF NOT EXISTS `tblImportInvoice` (
  `ID` int NOT NULL,
  `Ngaynhap` date NOT NULL,
  `Thue` int NOT NULL,
  `Tongtien` float NOT NULL,
  `tblSupplierID` int NOT NULL,
  `tblEmpolyeeID` int NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `tblSupplierID` (`tblSupplierID`),
  KEY `tblEmpolyeeID` (`tblEmployeeID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tblcustomer`
--

DROP TABLE IF EXISTS `tblCustomer`;
CREATE TABLE IF NOT EXISTS `tblCustomer` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Ten` varchar(255) NOT NULL,
  `Tendangnhap` varchar(255) NOT NULL,
  `Matkhau` varchar(255) NOT NULL,
  `Diachi` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Sodienthoai` varchar(255) NOT NULL,
  `Ghichu` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `tblCustomer`
--

INSERT INTO `tblCustomer` (`ID`, `Ten`, `Tendangnhap`, `Matkhau`, `Diachi`, `Email`, `Sodienthoai`, `Ghichu`) VALUES
(1, 'Nguyen Van An', 'an', '123', 'Ha Noi', 'vanan@gmail.com', '0947382717', 'VIP'),
(2, 'Nguyen Tien Dat', 'dat', '123', 'Bac Ninh', 'tiendat@gmail.com', '0918473645', 'Normal'),
(3, 'Le Minh Phu', 'phu', '123', 'Thai Binh', 'minhphu@gmail.com', '0928374657', 'Normal');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tblProduct`
--

DROP TABLE IF EXISTS `tblProduct`;
CREATE TABLE IF NOT EXISTS `tblProduct` (
  `ID` int NOT NULL,
  `Ten` varchar(255) NOT NULL,
  `Xuatxu` varchar(255) NOT NULL,
  `Mota` varchar(255) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `tblProduct`
--

INSERT INTO `tblProduct` (`ID`, `Ten`, `Xuatxu`, `Mota`) VALUES
(1, 'Laptop LENOVO L390', 'Trung Quoc', 'New 100%'),
(2, 'Tivi SONY V3', 'Trung Quoc', 'New 100%'),
(3, 'Điều hòa Panasonic', 'Han Quoc', 'New 100%'),
(4, 'Laptop ASUS Legion', 'Han Quoc', 'New 100%'),
(5, 'Máy giặt LG L1112', 'Nhat Ban', 'New 100%');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tblSoldProduct`
--

DROP TABLE IF EXISTS `tblSoldProduct`;
CREATE TABLE IF NOT EXISTS `tblSoldProduct` (
  `tblProduct` int NOT NULL,
  `Giaban` float NOT NULL,
  `Soluong` int NOT NULL,
  PRIMARY KEY (`tblProductID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `tblSoldProduct`
--

INSERT INTO `tblSoldProduct` (`tblProductID`, `Giaban`, `Soluong`) VALUES
(1, 12000, 3),
(2, 10000, 4),
(3, 8000, 3),
(4, 6000, 5),
(5, 11000, 6);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tblImportedProduct`
--

DROP TABLE IF EXISTS `tblImportedProduct`;
CREATE TABLE IF NOT EXISTS `tblImportedProduct` (
  `tblProductID` int NOT NULL,
  `Gianhap` float NOT NULL,
  `Soluong` int NOT NULL,
  PRIMARY KEY (`tblProductID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tblSupplier`
--

DROP TABLE IF EXISTS `tblSupplier`;
CREATE TABLE IF NOT EXISTS `tblSupplier` (
  `ID` int NOT NULL,
  `Ten` varchar(255) NOT NULL,
  `Diachi` varchar(255) NOT NULL,
  `Sodienthoai` varchar(255) NOT NULL,
  `Mota` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tblEmployee`
--

DROP TABLE IF EXISTS `tblEmployee`;
CREATE TABLE IF NOT EXISTS `tblEmployee` (
  `ID` int NOT NULL,
  `Ten` varchar(255) NOT NULL,
  `Tendangnhap` varchar(255) NOT NULL,
  `Matkhau` varchar(255) NOT NULL,
  `Diachi` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Sodienthoai` varchar(255) NOT NULL,
  `Vitri` varchar(255) NOT NULL,
  `Tinhtrang` varchar(255) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `tblEmployee`
--

INSERT INTO `tblEmployee` (`ID`, `Ten`, `Tendangnhap`, `Matkhau`, `Diachi`, `Email`, `Sodienthoai`, `Vitri`, `Tinhtrang`) VALUES
(1, 'Dang The Duy', 'duy', '123', 'Nghe An', 'theduy123@gmail.com', '0934284732', 'Manager', 'Active'),
(2, 'Dang Quoc', 'quoc', '123', 'Nghe An', 'Quoc@gmail.com', '0938374575', 'Seller', 'Active');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tblDeliveryEmployee`
--

DROP TABLE IF EXISTS `tblDeliveryEmployee`;
CREATE TABLE IF NOT EXISTS `tblDeliveryEmployee` (
  `ID` int NOT NULL,
  `Ten` varchar(255) NOT NULL,
  `Sodienthoai` varchar(255) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `tblDeliveryEmployee`
--

INSERT INTO `tblDeliveryEmployee` (`ID`, `Ten`, `Sodienthoai`) VALUES
(1, 'Le Trong Tan', '0938475856'),
(2, 'Vu Quoc Huy', '0947586754');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
