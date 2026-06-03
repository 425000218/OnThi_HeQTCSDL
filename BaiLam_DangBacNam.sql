CREATE DATABASE QLBH_NAMDB
GO

USE QLBH_NAMDB
GO

--BẢNG SẢN PHẨM
CREATE TABLE SanPham(
	MaSP INT PRIMARY KEY,
	TenSP NVARCHAR(200) NOT NULL,
	DonGia DECIMAL(10,2) NOT NULL
);

--BẢNG KHÁCH HÀNG
CREATE TABLE KhachHang(
	MaKH INT PRIMARY KEY,
	HoTenKH NVARCHAR(200) NOT NULL,
	SoDTKH VARCHAR(20),
	EmailKH VARCHAR(100)
);

--BẢNG HOÁ ĐƠN
CREATE TABLE HoaDon(
	MaHD INT PRIMARY KEY,
	MaKH INT NOT NULL,
	NgayLapHD DATE,
	FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH)
);

-- BẢNG CHI TIẾT HOÁ ĐƠN
CREATE TABLE CTHD(
	MaHD INT,
	MaKH INT,
	MaSP INT,
	SoLuong INT NOT NULL,
	DonGiaBan DECIMAL(10,2) NOT NULL,
	PRIMARY KEY (MaHD,MaSP),
	FOREIGN KEY (MaHD) REFERENCES HoaDon(MaHD),
	FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH),
	FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP)
);

--Dữ liệu mẫu cho bảng sản phẩm
INSERT INTO SanPham(MaSP,TenSP,DonGia)
VALUES
	(1001,'Laptop',1200),
	(1002,'Smartphone',800),
	(1003,'Table',400),
	(1004,'Cable',10);

--dữ liệu mẫu cho bảng Khách hàng
INSERT INTO KhachHang(MaKH,HoTenKH,SoDTKH,EmailKH)
VALUES
	(1,N'Nguyễn Văn An','123456789','an@example.com'),
	(2,N'Trần Hùng','987654321','hung@example.com'),
	(3,N'Ngô Đình Khoa','555444333','nkh@example.com');

--Dữ liệu cho bảng Hoá đơn
INSERT INTO HoaDon(MaHD,MaKH,NgayLapHD)
VALUES
	(101,1,'2024-08-01'),
	(102,2,'2024-08-02'),
	(103,3,'2024-08-03'),
	(104,1,'2024-08-04'),
	(105,3,'2024-08-05');

--Dữ liệu mẫu cho bảng CTHD
INSERT INTO CTHD(MaHD,MaKH,MaSP,SoLuong,DonGiaBan)
VALUES
	(101,1,1001,1,1200),
	(101,1,1002,2,800),
	(102,2,1003,1,400),
	(103,3,1002,1,800),
	(104,1,1002,1,800),
	(105,3,1004,4,10);

--Sau khi tạo xong, sử dụng SQL đã có để biên dịch và tạo DB

SELECT * FROM SanPham;
SELECT * FROM KhachHang;
SELECT * FROM HoaDon;
SELECT * FROM CTHD;



----260413 SQL thongtinbanhang4table - select.sql
---------------------------------------------------------
/*
Bài tập ngày 13/4/2026
Mã số sinh viên: 
*/
--Phần 1. Truy vấn từ 1 bảng dữ liệu và có điều kiện đơn giản
--Câu 1: Liệt kê danh sách tất cả các sản phẩm có đơn giá (DonGia) lớn hơn 500
SELECT * 
FROM SanPham
WHERE DonGia > 500

--Câu 2: Tìm thông tin chi tiết (Họ tên, Số điện thoại, Email) của khách hàng có MaKH là 3
SELECT HoTenKH,SoDTKH,EmailKH
FROM KhachHang
WHERE MaKH = 3;

--Câu 3: Hiển thị danh sách các hóa đơn được lập vào ngày '2024-08-01'
SELECT *
FROM HoaDon
WHERE NgayLapHD = '2024-08-01';

--Phần 2. Truy vấn từ nhiều bảng dữ liệu và có 2-3 điều kiện trong mỗi câu
--Câu 1: Hiển thị HoTenKH và TenSP của những khách hàng đã mua sản phẩm trong hóa đơn số 101
--SELECT * --KhachHang.HoTenKH,SanPham.TenSP
--FROM KhachHang
--JOIN CTHD ON KhachHang.MaKH = CTHD.MaKH
--JOIN SanPham ON CTHD.MaSP = SanPham.MaSP
--WHERE CTHD.MaHD = 101;

--SELECT KhachHang.HoTenKH, SanPham.TenSP
--FROM SanPham
--JOIN CTHD ON SanPham.MaSP = CTHD.MaSP
--JOIN KhachHang ON CTHD.MaKH = KhachHang.MaKH
--WHERE CTHD.MaHD = 101;

--SELECT KhachHang.HoTenKH, SanPham.TenSP
--FROM SanPham
--	JOIN CTHD 
--		ON SanPham.MaSP = CTHD.MaSP
--	JOIN KhachHang 
--		ON KhachHang.MaKH = CTHD.MaKH
--WHERE CTHD.MaHD = 101;

SELECT KhachHang.HoTenKH, SanPham.TenSP
FROM CTHD JOIN SanPham ON CTHD.MaSP = SanPham.MaSP
			JOIN KhachHang ON CTHD.MaKH = KhachHang.MaKH
WHERE CTHD.MaHD = 101;


--Câu 2: Liệt kê tên các sản phẩm và số lượng tương ứng đã được bán cho khách hàng 'Nguyễn Văn An' trong tháng 8 năm 2024
SELECT SanPham.TenSP, CTHD.SoLuong
FROM SanPham
JOIN CTHD ON SanPham.MaSP = CTHD.MaSP
JOIN HoaDon ON CTHD.MaHD = HoaDon.MaHD
JOIN KhachHang ON HoaDon.MaKH = KhachHang.MaKH
WHERE KhachHang.HoTenKH = N'Nguyễn Văn An'
    AND MONTH(HoaDon.NgayLapHD) = 8
    AND YEAR(HoaDon.NgayLapHD) = 2024;


--Câu 3: Cho biết thông tin hóa đơn (MaHD, NgayLapHD) và tên sản phẩm có DonGiaBan từ 800 trở lên của khách hàng 'Trần Hùng'
SELECT HoaDon.MaHD, HoaDon.NgayLapHD, SanPham.TenSP
FROM CTHD
	JOIN SanPham ON CTHD.MaSP = SanPham.MaSP
	JOIN KhachHang ON CTHD.MaKH = KhachHang.MaKH
	JOIN HoaDon ON CTHD.MaHD = HoaDon.MaHD
WHERE
	CTHD.DonGiaBan >= 800
	AND KhachHang.HoTenKH = N'Trần Hùng';

--alias -- ko quen
SELECT hd.MaHD,hd.NgayLapHD,sp.TenSP
FROM CTHD ct
	JOIN SanPham sp ON ct.MaSP = sp.MaSP
	JOIN KhachHang kh ON ct.MaKH = kh.MaKH
	JOIN HoaDon hd ON ct.MaHD = hd.MaHD
WHERE
	ct.DonGiaBan >=800
	AND kh.HoTenKH = N'Trần Hùng';



--Phần 3. Truy vấn từ nhiều bảng dữ liệu có sử dụng hàm tổng hợp
--Câu 1: Tính tổng số lượng sản phẩm đã bán được cho mỗi loại sản phẩm (hiển thị TenSP và Tổng số lượng)
-- Lưu ý: Cần GROUP BY theo TenSP để dùng hàm SUM. Nếu bỏ GROUP BY, SQL Server sẽ báo lỗi.
SELECT sp.TenSP,
       SUM(ct.SoLuong) AS TongSoLuong
FROM SanPham sp
JOIN CTHD ct ON sp.MaSP = ct.MaSP
GROUP BY sp.TenSP;

-- Câu 2: Tính tổng doanh thu (Tổng của SoLuong * DonGiaBan) của từng khách hàng dựa trên các hóa đơn họ đã mua
-- Chú ý: Doanh thu phải tính từ bảng CTHD theo mỗi hóa đơn, sau đó nhóm theo khách hàng.
SELECT kh.HoTenKH,
       SUM(ct.SoLuong * ct.DonGiaBan) AS TongDoanhThu
FROM KhachHang kh
JOIN HoaDon hd ON kh.MaKH = hd.MaKH
JOIN CTHD ct ON hd.MaHD = ct.MaHD
GROUP BY kh.HoTenKH;

-- Câu 3: Cho biết số lượng hóa đơn mà mỗi khách hàng đã thực hiện (hiển thị HoTenKH và Số lượng hóa đơn)
-- Sử dụng COUNT(DISTINCT) để tránh đếm trùng nếu cùng hóa đơn xuất hiện nhiều lần do nhiều dòng chi tiết.
SELECT kh.HoTenKH,
       COUNT(DISTINCT hd.MaHD) AS SoLuongHoaDon
FROM KhachHang kh
JOIN HoaDon hd ON kh.MaKH = hd.MaKH
GROUP BY kh.HoTenKH;

--Phần 4. Truy vấn từ nhiều bảng dữ liệu có sử dụng hàm HAVING trong GROUP BY
--Câu 1: Liệt kê danh sách các hóa đơn có tổng trị giá (thành tiền) lớn hơn 1500
SELECT ct.MaHD,
       SUM(ct.SoLuong * ct.DonGiaBan) AS TongTriGia
FROM CTHD ct
GROUP BY ct.MaHD
HAVING SUM(ct.SoLuong * ct.DonGiaBan) > 1500;

--Câu 2: Tìm những khách hàng đã mua từ 2 loại sản phẩm khác nhau trở lên trong hệ thống
SELECT kh.HoTenKH,
       COUNT(DISTINCT ct.MaSP) AS SoLoaiSanPham
FROM KhachHang kh
JOIN CTHD ct ON kh.MaKH = ct.MaKH
GROUP BY kh.HoTenKH
HAVING COUNT(DISTINCT ct.MaSP) >= 2;

--Câu 3: Hiển thị tên những sản phẩm đã được bán ra với tổng số lượng tích lũy trên tất cả các hóa đơn lớn hơn 3
SELECT sp.TenSP,
       SUM(ct.SoLuong) AS TongSoLuong
FROM SanPham sp
JOIN CTHD ct ON sp.MaSP = ct.MaSP
GROUP BY sp.TenSP
HAVING SUM(ct.SoLuong) > 3;

--Phần 5. Truy vấn có sử dụng Sub-query
--Câu 1: Liệt kê tên các sản phẩm có đơn giá cao hơn đơn giá trung bình của tất cả các sản phẩm trong bảng SanPham
SELECT TenSP
FROM SanPham
WHERE DonGia > (SELECT AVG(DonGia) FROM SanPham);

--Câu 2: Tìm thông tin những khách hàng (MaKH, HoTenKH) đã từng mua sản phẩm 'Smartphone'
SELECT DISTINCT kh.MaKH,
       kh.HoTenKH
FROM KhachHang kh
JOIN HoaDon hd ON kh.MaKH = hd.MaKH
JOIN CTHD ct ON hd.MaHD = ct.MaHD
JOIN SanPham sp ON ct.MaSP = sp.MaSP
WHERE sp.TenSP = N'Smartphone';

--Câu 3: Hiển thị danh sách các sản phẩm chưa từng xuất hiện trong bất kỳ hóa đơn bán hàng nào
-- Nếu bỏ điều kiện NOT EXISTS, có thể trả về cả sản phẩm đã bán.
SELECT sp.TenSP
FROM SanPham sp
WHERE NOT EXISTS (
    SELECT 1
    FROM CTHD ct
    WHERE ct.MaSP = sp.MaSP
);



----260417 BT SQL thongtinbanhang4table - query insert update.sql
--------------------------------------------------------------------------
/*
Bài tập ngày 
Mã số sinh viên: 
*/

/* bài tập phần insert, update, delete */

--Phần 1. Thêm dữ liệu (INSERT)
--1. Thêm một khách hàng mới vào bảng KhachHang với các thông tin: Mã KH là 4, tên 'Lê Văn Tám', số điện thoại '0909123456', email 'tamlv@example.com'.
INSERT INTO KhachHang(MaKH, HoTenKH, SoDTKH, EmailKH)
VALUES (4, N'Lê Văn Tám', '0909123456', 'tamlv@example.com');
-- Nếu MaKH trùng với giá trị đã tồn tại, câu lệnh trên sẽ lỗi do ràng buộc PRIMARY KEY.

--2. Thêm một sản phẩm mới vào bảng SanPham có mã 1005, tên 'Mouse Wireless', đơn giá 25.
INSERT INTO SanPham(MaSP, TenSP, DonGia)
VALUES (1005, N'Mouse Wireless', 25);
-- Nếu bỏ cột DonGia hoặc gán NULL, sẽ lỗi vì DonGia được khai báo NOT NULL.

--3. Thêm một hóa đơn mới cho khách hàng có mã 2 vào ngày hiện tại (mã HD tự chọn hoặc theo thứ tự tiếp theo).
INSERT INTO HoaDon(MaHD, MaKH, NgayLapHD)
VALUES (106, 2, CONVERT(date, GETDATE()));
-- Chú ý: MaHD phải là duy nhất và MaKH phải tồn tại trong KhachHang, nếu không sẽ vi phạm khóa ngoại.

--4. Thêm một bản ghi vào bảng CTHD cho biết hóa đơn 101 mua thêm sản phẩm 1003 với số lượng 1 và đơn giá bán là 400.
INSERT INTO CTHD(MaHD, MaKH, MaSP, SoLuong, DonGiaBan)
VALUES (101, 1, 1003, 1, 400);
-- Nếu MaHD hoặc MaSP không tồn tại trong bảng tham chiếu, câu lệnh sẽ lỗi vì khóa ngoại.

--5. Thực hiện thêm nhanh 2 sản phẩm cùng lúc vào bảng SanPham bằng một câu lệnh INSERT.
INSERT INTO SanPham(MaSP, TenSP, DonGia)
VALUES
    (1006, N'Keyboard', 45),
    (1007, N'Monitor', 150);
-- Thêm nhiều dòng trong 1 INSERT giúp tối ưu khi chèn dữ liệu mẫu.

--Phần 2. Cập nhật dữ liệu (UPDATE)
--1. Cập nhật lại số điện thoại của khách hàng 'Nguyễn Văn An' thành '0111222333'.
UPDATE KhachHang
SET SoDTKH = '0111222333'
WHERE HoTenKH = N'Nguyễn Văn An';
-- Nếu điều kiện WHERE sai hoặc không có dữ liệu, sẽ không cập nhật bản ghi nào.

--2. Tăng đơn giá của tất cả các sản phẩm trong bảng SanPham lên 10%.
UPDATE SanPham
SET DonGia = DonGia * 1.10;
-- Phải cẩn thận nếu không có điều kiện WHERE, vì toàn bộ sản phẩm sẽ bị thay đổi.

--3. Cập nhật lại ngày lập hóa đơn của hóa đơn số 102 thành '2024-08-15'.
UPDATE HoaDon
SET NgayLapHD = '2024-08-15'
WHERE MaHD = 102;
-- Nếu MaHD không tồn tại, kết quả là không có dòng nào bị cập nhật.

--4. Giảm giá 5% DonGiaBan trong bảng CTHD cho tất cả các chi tiết thuộc hóa đơn 101.
UPDATE CTHD
SET DonGiaBan = DonGiaBan * 0.95
WHERE MaHD = 101;
-- Đây là cập nhật theo điều kiện trên bảng con, không ảnh hưởng đến hóa đơn khác.

--5. Thay đổi tên sản phẩm 'Cable' thành 'USB Type-C Cable' và cập nhật đơn giá mới là 15.
UPDATE SanPham
SET TenSP = N'USB Type-C Cable',
    DonGia = 15
WHERE MaSP = 1004;
-- Nếu chỉ dùng WHERE TenSP = 'Cable' thì nếu tên thay đổi trước đó sẽ không tìm được bản ghi.

--Phần 3. Xóa dữ liệu (DELETE)
--1. Xóa sản phẩm có mã 1004 khỏi bảng SanPham (Lưu ý kiểm tra ràng buộc khóa ngoại).
DELETE FROM CTHD
WHERE MaSP = 1004;
DELETE FROM SanPham
WHERE MaSP = 1004;
-- Nếu xóa trực tiếp từ SanPham trước khi xóa CTHD, sẽ vi phạm ràng buộc khoá ngoại của CTHD.

--2. Xóa tất cả các chi tiết hóa đơn của hóa đơn số 105 trong bảng CTHD.
DELETE FROM CTHD
WHERE MaHD = 105;
-- Đây là thao tác xóa dữ liệu con, không xóa hóa đơn gốc.

--3. Xóa khách hàng có tên 'Ngô Đình Khoa' (Giả sử khách hàng này chưa có hóa đơn).
DELETE FROM KhachHang
WHERE HoTenKH = N'Ngô Đình Khoa';
-- Nếu khách hàng đã có hóa đơn, câu lệnh sẽ bị khóa ngoại ngăn chặn, hoặc phải xóa trước dữ liệu hóa đơn con.

--4. Xóa các hóa đơn được lập trước ngày '2024-08-01'.
DELETE FROM CTHD
WHERE MaHD IN (
    SELECT MaHD
    FROM HoaDon
    WHERE NgayLapHD < '2024-08-01'
);
DELETE FROM HoaDon
WHERE NgayLapHD < '2024-08-01';
-- Phải xóa bảng con CTHD trước, vì HoaDon là bảng cha và có ràng buộc FK với CTHD.

--5. Xóa tất cả các sản phẩm có đơn giá nhỏ hơn 50.
DELETE FROM CTHD
WHERE MaSP IN (
    SELECT MaSP
    FROM SanPham
    WHERE DonGia < 50
);
DELETE FROM SanPham
WHERE DonGia < 50;
-- Nếu không xóa trước CTHD, sẽ gây lỗi FK khi cố gắng xóa sản phẩm đang được tham chiếu.



-------260420 bt SQL thongtinbanhang4table - store procedure.sql
----------------------------------------------------------------------------
/*
Bài tập ngày 
Mã số sinh viên: 
*/

/* bài tập phần store procedure */

--Phần 1. Viết thủ tục (Stored Procedure - No Param / Input Param)
--1. Viết thủ tục sp_TatCaSanPham để hiển thị danh sách tất cả sản phẩm hiện có.
CREATE PROCEDURE sp_TatCaSanPham
AS
BEGIN
    SELECT *
    FROM SanPham;
END;
GO

--2. Viết thủ tục sp_TimKhachHang nhận vào MaKH và hiển thị thông tin chi tiết của khách hàng đó.
CREATE PROCEDURE sp_TimKhachHang
    @MaKH INT
AS
BEGIN
    SELECT *
    FROM KhachHang
    WHERE MaKH = @MaKH;
END;
GO

--3. Viết thủ tục sp_HoaDonTheoNgay nhận vào một giá trị ngày, hiển thị các hóa đơn lập trong ngày đó.
CREATE PROCEDURE sp_HoaDonTheoNgay
    @Ngay DATE
AS
BEGIN
    SELECT *
    FROM HoaDon
    WHERE NgayLapHD = @Ngay;
END;
GO

--4. Viết thủ tục sp_SanPhamGiaCao hiển thị các sản phẩm có đơn giá lớn hơn một giá trị X truyền vào.
CREATE PROCEDURE sp_SanPhamGiaCao
    @GiaX DECIMAL(10,2)
AS
BEGIN
    SELECT *
    FROM SanPham
    WHERE DonGia > @GiaX;
END;
GO

--5. Viết thủ tục sp_ChiTietMuaHang nhận vào MaHD, hiển thị tên các sản phẩm và số lượng tương ứng của hóa đơn đó.
CREATE PROCEDURE sp_ChiTietMuaHang
    @MaHD INT
AS
BEGIN
    SELECT sp.TenSP,
           ct.SoLuong
    FROM CTHD ct
    JOIN SanPham sp ON ct.MaSP = sp.MaSP
    WHERE ct.MaHD = @MaHD;
END;
GO

--Phần 2. Viết thủ tục (Stored Procedure - Output Param)
--1. Viết thủ tục nhận vào MaKH, trả về (Output) tổng số hóa đơn mà khách hàng đó đã mua.
CREATE PROCEDURE sp_DemHoaDonCuaKhachHang
    @MaKH INT,
    @TongHoaDon INT OUTPUT
AS
BEGIN
    SELECT @TongHoaDon = COUNT(*)
    FROM HoaDon
    WHERE MaKH = @MaKH;
END;
GO

--2. Viết thủ tục nhận vào MaHD, trả về tổng thành tiền (Số lượng * Đơn giá bán) của hóa đơn đó.
CREATE PROCEDURE sp_TongThanhTienHoaDon
    @MaHD INT,
    @TongThanhTien DECIMAL(18,2) OUTPUT
AS
BEGIN
    SELECT @TongThanhTien = SUM(SoLuong * DonGiaBan)
    FROM CTHD
    WHERE MaHD = @MaHD;
END;
GO

--3. Viết thủ tục nhận vào MaSP, trả về tổng số lượng sản phẩm đó đã bán được trên tất cả các hóa đơn.
CREATE PROCEDURE sp_TongSoLuongBanDuoc
    @MaSP INT,
    @TongSoLuong INT OUTPUT
AS
BEGIN
    SELECT @TongSoLuong = SUM(SoLuong)
    FROM CTHD
    WHERE MaSP = @MaSP;
END;
GO

--4. Viết thủ tục trả về tên sản phẩm có đơn giá cao nhất hiện nay.
CREATE PROCEDURE sp_TenSanPhamGiaNhat
    @TenSP NVARCHAR(200) OUTPUT
AS
BEGIN
    SELECT TOP 1 @TenSP = TenSP
    FROM SanPham
    ORDER BY DonGia DESC;
END;
GO

--5. Viết thủ tục nhận vào tháng/năm, trả về tổng doanh thu của tháng đó.
CREATE PROCEDURE sp_DoanhThuTheoThangNam
    @Thang INT,
    @Nam INT,
    @TongDoanhThu DECIMAL(18,2) OUTPUT
AS
BEGIN
    SELECT @TongDoanhThu = SUM(ct.SoLuong * ct.DonGiaBan)
    FROM CTHD ct
    JOIN HoaDon hd ON ct.MaHD = hd.MaHD
    WHERE MONTH(hd.NgayLapHD) = @Thang
      AND YEAR(hd.NgayLapHD) = @Nam;
END;
GO





------SQL thongtinbanhang4table - Transaction.sql
-----------------------------------------------------------
/*
Bài tập ngày 
Mã số sinh viên: 
*/

--Phần: Transaction

--1. Viết thủ tục (có Transaction) thực hiện việc thêm một khách hàng mới và đồng thời thêm một hóa đơn đầu tiên cho khách hàng đó. Nếu một trong hai lệnh lỗi thì hủy bỏ toàn bộ.
CREATE PROCEDURE sp_ThemKhachHangVaHoaDon
    @MaKH INT,
    @HoTenKH NVARCHAR(200),
    @SoDTKH VARCHAR(20),
    @EmailKH VARCHAR(100),
    @MaHD INT,
    @NgayLapHD DATE
AS
BEGIN
    BEGIN TRANSACTION;
    BEGIN TRY
        INSERT INTO KhachHang(MaKH, HoTenKH, SoDTKH, EmailKH)
        VALUES (@MaKH, @HoTenKH, @SoDTKH, @EmailKH);

        INSERT INTO HoaDon(MaHD, MaKH, NgayLapHD)
        VALUES (@MaHD, @MaKH, @NgayLapHD);

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO
-- Nếu không dùng transaction, một lệnh thành công và lệnh kia lỗi có thể để lại dữ liệu không toàn vẹn.

--2. Viết thủ tục (có Transaction) để cập nhật giảm giá 10% cho sản phẩm 'Laptop', đồng thời cập nhật lại đơn giá bán trong bảng CTHD cho sản phẩm này. Sử dụng ROLLBACK nếu giá sau khi giảm nhỏ hơn 500.
CREATE PROCEDURE sp_GiamGiaLaptopVaCapNhatCTHD
AS
BEGIN
    BEGIN TRANSACTION;
    BEGIN TRY
        DECLARE @MaSP INT;
        DECLARE @DonGiaMoi DECIMAL(10,2);

        SELECT @MaSP = MaSP, @DonGiaMoi = DonGia * 0.90
        FROM SanPham
        WHERE TenSP = N'Laptop';

        IF @DonGiaMoi < 500
        BEGIN
            ROLLBACK TRANSACTION;
            RAISERROR('Giá sau khi giảm nhỏ hơn 500, hủy giao dịch.', 16, 1);
            RETURN;
        END

        UPDATE SanPham
        SET DonGia = @DonGiaMoi
        WHERE MaSP = @MaSP;

        UPDATE CTHD
        SET DonGiaBan = DonGiaBan * 0.90
        WHERE MaSP = @MaSP;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

--3. Viết thủ tục (có Transaction) thực hiện xóa một hóa đơn: Trước tiên xóa dữ liệu trong CTHD, sau đó xóa trong HoaDon. Đảm bảo tính toàn vẹn dữ liệu.
CREATE PROCEDURE sp_XoaHoaDon
    @MaHD INT
AS
BEGIN
    BEGIN TRANSACTION;
    BEGIN TRY
        DELETE FROM CTHD
        WHERE MaHD = @MaHD;

        DELETE FROM HoaDon
        WHERE MaHD = @MaHD;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO
-- Phải xóa bảng con trước bảng cha để tránh lỗi ràng buộc khóa ngoại.

--4. Viết thủ tục (có Transaction) thực hiện chuyển một mặt hàng từ hóa đơn 101 sang hóa đơn 102 (Xóa ở 101, Thêm vào 102).
CREATE PROCEDURE sp_ChuyenMatHangTu101Sang102
    @MaSP INT
AS
BEGIN
    BEGIN TRANSACTION;
    BEGIN TRY
        DECLARE @MaKH INT;
        DECLARE @SoLuong INT;
        DECLARE @DonGiaBan DECIMAL(10,2);

        SELECT @MaKH = MaKH, @SoLuong = SoLuong, @DonGiaBan = DonGiaBan
        FROM CTHD
        WHERE MaHD = 101 AND MaSP = @MaSP;

        IF @MaKH IS NULL
        BEGIN
            ROLLBACK TRANSACTION;
            RAISERROR('Không tìm thấy mặt hàng trong hóa đơn 101.', 16, 1);
            RETURN;
        END;

        DELETE FROM CTHD
        WHERE MaHD = 101 AND MaSP = @MaSP;

        INSERT INTO CTHD(MaHD, MaKH, MaSP, SoLuong, DonGiaBan)
        VALUES (102, @MaKH, @MaSP, @SoLuong, @DonGiaBan);

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO





------SQL thongtinbanhang4table - trigger.sql
------------------------------------------------------------
/*
Bài tập ngày 
Mã số sinh viên: 
*/

/* bài tập phần store procedure, trigger */

--Phần 4. Câu hỏi về Trigger
--1. Viết Trigger trg_CheckDonGia trên bảng SanPham để đảm bảo khi thêm mới hoặc cập nhật, đơn giá sản phẩm không được nhỏ hơn 0.
CREATE TRIGGER trg_CheckDonGia
ON SanPham
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS(
        SELECT 1
        FROM inserted
        WHERE DonGia < 0
    )
    BEGIN
        RAISERROR('DonGia không được nhỏ hơn 0.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END;
GO
-- Nếu không có trigger này, người dùng có thể nhập DonGia âm và dữ liệu sẽ sai logic kinh doanh.

--2. Viết Trigger trên bảng CTHD sao cho khi một chi tiết hóa đơn được thêm vào, đơn giá bán (DonGiaBan) mặc định phải bằng DonGia trong bảng SanPham nếu người dùng để trống hoặc bằng 0.
CREATE TRIGGER trg_DefaultDonGiaBan
ON CTHD
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE ct
    SET ct.DonGiaBan = sp.DonGia
    FROM CTHD ct
    JOIN inserted i ON ct.MaHD = i.MaHD AND ct.MaSP = i.MaSP
    JOIN SanPham sp ON ct.MaSP = sp.MaSP
    WHERE i.DonGiaBan = 0;
END;
GO
-- Nếu không thực hiện, DonGiaBan có thể bị 0 và tạo thành doanh thu sai.

--3. Viết Trigger ngăn chặn việc xóa khách hàng nếu khách hàng đó đã có ít nhất một hóa đơn trong hệ thống.
CREATE TRIGGER trg_PreventDeleteKhachHang
ON KhachHang
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS(
        SELECT 1
        FROM deleted d
        JOIN HoaDon hd ON d.MaKH = hd.MaKH
    )
    BEGIN
        RAISERROR('Không thể xóa khách hàng đã có hóa đơn.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    DELETE KhachHang
    WHERE MaKH IN (SELECT MaKH FROM deleted);
END;
GO
-- Trigger này bảo toàn toàn vẹn tham chiếu, nếu không có thì xóa khách hàng có thể để lại hóa đơn mồ côi.

--4. Viết Trigger tự động cập nhật lại ngày lập hóa đơn thành ngày hiện tại (GETDATE()) mỗi khi có thao tác chỉnh sửa thông tin hóa đơn.
CREATE TRIGGER trg_AutoUpdateNgayLapHD
ON HoaDon
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE hd
    SET NgayLapHD = CONVERT(date, GETDATE())
    FROM HoaDon hd
    JOIN inserted i ON hd.MaHD = i.MaHD;
END;
GO
-- Việc này giúp luôn cập nhật ngày sửa đổi, nếu không có trigger thì ngày lập hóa đơn sẽ giữ giá trị cũ.

--5. Viết Trigger trên bảng CTHD, khi xóa một sản phẩm khỏi hóa đơn, nếu hóa đơn đó không còn sản phẩm nào thì tự động xóa luôn hóa đơn đó trong bảng
CREATE TRIGGER trg_DeleteHoaDonIfNoCTHD
ON CTHD
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
    DELETE hd
    FROM HoaDon hd
    LEFT JOIN CTHD ct ON hd.MaHD = ct.MaHD
    WHERE ct.MaHD IS NULL
      AND hd.MaHD IN (SELECT MaHD FROM deleted);
END;
GO
-- Nếu không xóa hóa đơn khi không còn chi tiết, sẽ tồn tại hóa đơn rỗng, không phản ánh đúng trạng thái bán hàng.

