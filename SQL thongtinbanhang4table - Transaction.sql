/*
Bài tập ngày 
Mã số sinh viên: 
*/

--Phần: Transaction

--1. Viết thủ tục (có Transaction) thực hiện việc thêm một khách hàng mới và đồng thời thêm một hóa đơn đầu tiên cho khách hàng đó. Nếu một trong hai lệnh lỗi thì hủy bỏ toàn bộ.

--2. Viết thủ tục (có Transaction) để cập nhật giảm giá 10% cho sản phẩm 'Laptop', đồng thời cập nhật lại đơn giá bán trong bảng CTHD cho sản phẩm này. Sử dụng ROLLBACK nếu giá sau khi giảm nhỏ hơn 500.

--3. Viết thủ tục (có Transaction) thực hiện xóa một hóa đơn: Trước tiên xóa dữ liệu trong CTHD, sau đó xóa trong HoaDon. Đảm bảo tính toàn vẹn dữ liệu.

--4. Viết thủ tục (có Transaction) thực hiện chuyển một mặt hàng từ hóa đơn 101 sang hóa đơn 102 (Xóa ở 101, Thêm vào 102).
