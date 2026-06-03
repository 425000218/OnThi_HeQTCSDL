/*
Bài tập ngày 
Mã số sinh viên: 
*/

/* bài tập phần store procedure, trigger */

--Phần 4. Câu hỏi về Trigger
--1. Viết Trigger trg_CheckDonGia trên bảng SanPham để đảm bảo khi thêm mới hoặc cập nhật, đơn giá sản phẩm không được nhỏ hơn 0.

--2. Viết Trigger trên bảng CTHD sao cho khi một chi tiết hóa đơn được thêm vào, đơn giá bán (DonGiaBan) mặc định phải bằng DonGia trong bảng SanPham nếu người dùng để trống hoặc bằng 0.

--3. Viết Trigger ngăn chặn việc xóa khách hàng nếu khách hàng đó đã có ít nhất một hóa đơn trong hệ thống.

--4. Viết Trigger tự động cập nhật lại ngày lập hóa đơn thành ngày hiện tại (GETDATE()) mỗi khi có thao tác chỉnh sửa thông tin hóa đơn.

--5. Viết Trigger trên bảng CTHD, khi xóa một sản phẩm khỏi hóa đơn, nếu hóa đơn đó không còn sản phẩm nào thì tự động xóa luôn hóa đơn đó trong bảng
