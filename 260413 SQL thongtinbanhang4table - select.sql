/*
Bài tập ngày 13/4/2026
Mã số sinh viên: 
*/
--Phần 1. Truy vấn từ 1 bảng dữ liệu và có điều kiện đơn giản
--Câu 1: Liệt kê danh sách tất cả các sản phẩm có đơn giá (DonGia) lớn hơn 500

--Câu 2: Tìm thông tin chi tiết (Họ tên, Số điện thoại, Email) của khách hàng có MaKH là 3

--Câu 3: Hiển thị danh sách các hóa đơn được lập vào ngày '2024-08-01'

--Phần 2. Truy vấn từ nhiều bảng dữ liệu và có 2-3 điều kiện trong mỗi câu
--Câu 1: Hiển thị HoTenKH và TenSP của những khách hàng đã mua sản phẩm trong hóa đơn số 101

--Câu 2: Liệt kê tên các sản phẩm và số lượng tương ứng đã được bán cho khách hàng 'Nguyễn Văn An' trong tháng 8 năm 2024

--Câu 3: Cho biết thông tin hóa đơn (MaHD, NgayLapHD) và tên sản phẩm có DonGiaBan từ 800 trở lên của khách hàng 'Trần Hùng'

--Phần 3. Truy vấn từ nhiều bảng dữ liệu có sử dụng hàm tổng hợp
--Câu 1: Tính tổng số lượng sản phẩm đã bán được cho mỗi loại sản phẩm (hiển thị TenSP và Tổng số lượng)

--Câu 2: Tính tổng doanh thu (Tổng của SoLuong * DonGiaBan) của từng khách hàng dựa trên các hóa đơn họ đã mua

--Câu 3: Cho biết số lượng hóa đơn mà mỗi khách hàng đã thực hiện (hiển thị HoTenKH và Số lượng hóa đơn)

--Phần 4. Truy vấn từ nhiều bảng dữ liệu có sử dụng hàm HAVING trong GROUP BY
--Câu 1: Liệt kê danh sách các hóa đơn có tổng trị giá (thành tiền) lớn hơn 1500

--Câu 2: Tìm những khách hàng đã mua từ 2 loại sản phẩm khác nhau trở lên trong hệ thống

--Câu 3: Hiển thị tên những sản phẩm đã được bán ra với tổng số lượng tích lũy trên tất cả các hóa đơn lớn hơn 3

--Phần 5. Truy vấn có sử dụng Sub-query
--Câu 1: Liệt kê tên các sản phẩm có đơn giá cao hơn đơn giá trung bình của tất cả các sản phẩm trong bảng SanPham

--Câu 2: Tìm thông tin những khách hàng (MaKH, HoTenKH) đã từng mua sản phẩm 'Smartphone'

--Câu 3: Hiển thị danh sách các sản phẩm chưa từng xuất hiện trong bất kỳ hóa đơn bán hàng nào
