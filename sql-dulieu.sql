
CREATE DATABASE QuanLyBan_Hang;
go
USE QuanLyBan_Hang;

-- Bảng Sản phẩm
CREATE TABLE SanPham (
    MaSP INT PRIMARY KEY,
    TenSP NVARCHAR(100) NOT NULL,
    DonGia DECIMAL(10,2) NOT NULL
);

-- Bảng Khách hàng
CREATE TABLE KhachHang (
    MaKH INT PRIMARY KEY,
    HoTenKH NVARCHAR(100) NOT NULL,
    SoDTKH VARCHAR(20),
    EmailKH VARCHAR(100)
);

-- Bảng Hóa đơn
CREATE TABLE HoaDon (
    MaHD INT PRIMARY KEY,
    MaKH INT NOT NULL,
    NgayLapHD DATE,
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH)
);

-- Bảng Chi tiết hóa đơn
CREATE TABLE CTHD (
    MaHD INT,
    MaKH INT,
    MaSP INT,
    SoLuong INT NOT NULL,
    DonGiaBan DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (MaHD, MaSP),
    FOREIGN KEY (MaHD) REFERENCES HoaDon(MaHD),
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH),
    FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP)
);

-- Dữ liệu mẫu cho bảng SanPham
INSERT INTO SanPham (MaSP, TenSP, DonGia) VALUES
(1001, 'Laptop', 1200),
(1002, 'Smartphone', 800),
(1003, 'Tablet', 400),
(1004, 'Cable', 10);

-- Dữ liệu mẫu cho bảng KhachHang
INSERT INTO KhachHang (MaKH, HoTenKH, SoDTKH, EmailKH) VALUES
(1, N'Nguyễn Văn An', '123456789', 'an@example.com'),
(2, N'Trần Hùng', '987654321', 'hung@example.com'),
(3, N'Ngô Đình Khoa', '555444333', 'nkh@example.com');

-- Dữ liệu mẫu cho bảng HoaDon
INSERT INTO HoaDon (MaHD, MaKH, NgayLapHD) VALUES
(101, 1, '2024-08-01'),
(102, 2, '2024-08-02'),
(103, 3, '2024-08-03'),
(104, 1, '2024-08-04'),
(105, 3, '2024-08-05'); -- Lưu ý: Ngày 45514 trong Excel là số serial, tương ứng 2024-08-05

-- Dữ liệu mẫu cho bảng CTHD
INSERT INTO CTHD (MaHD, MaKH, MaSP, SoLuong, DonGiaBan) VALUES
(101, 1, 1001, 1, 1200),
(101, 1, 1002, 2, 800),
(102, 2, 1003, 1, 400),
(103, 3, 1002, 1, 800),
(104, 1, 1002, 1, 800),
(105, 3, 1004, 4, 10);

--Sau khi tạo xong, sử dụng SQL đã có để biên dịch và tạo DB
SELECT * FROM SanPham;
SELECT * FROM KhachHang;
SELECT * FROM HoaDon;
SELECT * FROM CTHD;

