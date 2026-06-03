# Vấn đáp dự kiến cho môn Quản trị Cơ sở Dữ liệu

## 1. Giới thiệu chung về hệ quản trị cơ sở dữ liệu

- Cơ sở dữ liệu (CSDL) là nơi lưu trữ dữ liệu có cấu trúc.
- Hệ quản trị cơ sở dữ liệu (DBMS) giúp quản lý dữ liệu, thực hiện truy vấn, đảm bảo toàn vẹn và bảo mật.
- Trong bài tập này, các bảng chính là: `SanPham`, `KhachHang`, `HoaDon`, `CTHD`.
- Quan hệ giữa các bảng:
  - `HoaDon.MaKH` tham chiếu `KhachHang.MaKH`
  - `CTHD.MaHD` tham chiếu `HoaDon.MaHD`
  - `CTHD.MaKH` tham chiếu `KhachHang.MaKH`
  - `CTHD.MaSP` tham chiếu `SanPham.MaSP`

## 2. Các loại ràng buộc (constraints)

### 2.1 Khóa chính (PRIMARY KEY)
- Định nghĩa: xác định duy nhất mỗi bản ghi trong bảng.
- Ví dụ: `SanPham.MaSP`, `KhachHang.MaKH`, `HoaDon.MaHD`, `CTHD(MaHD, MaSP)`.
- Nếu không có khóa chính:
  - bảng có thể chứa bản ghi trùng lặp,
  - khó đảm bảo mỗi dòng là duy nhất,
  - không thể dễ dàng liên kết với các bảng khác.

### 2.2 Khóa ngoại (FOREIGN KEY)
- Định nghĩa: liên kết trường trong một bảng với khóa chính của bảng khác.
- Ví dụ: `HoaDon.MaKH REFERENCES KhachHang(MaKH)`.
- Vai trò:
  - bảo toàn tham chiếu,
  - ngăn chặn dữ liệu con không có dữ liệu cha,
  - giúp truy vấn JOIN chính xác.
- Nếu không có khóa ngoại:
  - có thể tồn tại giá trị tham chiếu không hợp lệ,
  - hóa đơn có thể trỏ đến khách hàng không tồn tại,
  - dẫn đến mất mối quan hệ và dữ liệu không toàn vẹn.

### 2.3 NOT NULL
- Ép buộc trường phải có giá trị.
- Ví dụ: `TenSP NVARCHAR(200) NOT NULL`, `DonGia DECIMAL(10,2) NOT NULL`.
- Nếu bỏ `NOT NULL`, dữ liệu có thể chứa `NULL`, dẫn đến:
  - lỗi khi tính toán số học,
  - giá trị tính toán sai hoặc không xác định,
  - logic nghiệp vụ không rõ ràng.

### 2.4 UNIQUE
- Đảm bảo giá trị trong một cột hoặc tập hợp cột là duy nhất.
- Giúp tránh trùng lặp khi cần mã, email, số điện thoại.

### 2.5 CHECK
- Kiểm tra giá trị nhập vào thỏa mãn điều kiện.
- Ví dụ: `CHECK (DonGia >= 0)`.
- Nếu thiếu, dữ liệu có thể sai về mặt nghiệp vụ (như giá âm).

### 2.6 DEFAULT
- Cung cấp giá trị mặc định khi người dùng không nhập.
- Ví dụ trigger có thể gán `DonGiaBan` nếu người dùng để 0.
- Nếu không có `DEFAULT`, có thể phải xử lý thủ công từng dòng.

### 2.7 Trigger khác với constraint như thế nào?
- Constraint là ràng buộc khai báo tại cấp độ cấu trúc bảng.
  - Tự động kiểm tra khi dữ liệu được INSERT hoặc UPDATE.
  - Thường đơn giản, hiệu năng cao và dễ hiểu.
- Trigger là mã SQL được chạy tự động khi có sự kiện dữ liệu.
  - Có thể thực hiện logic phức tạp hơn, chẳng hạn cập nhật tự động, ghi log hoặc hủy thao tác.
  - Trigger có thể làm việc với nhiều dòng cùng lúc và có thể gây ảnh hưởng hiệu năng nếu dùng không cẩn thận.
- Các loại constraint phổ biến (thường có 5 loại chính):
  1. `PRIMARY KEY`
  2. `FOREIGN KEY`
  3. `NOT NULL`
  4. `UNIQUE`
  5. `CHECK`
  - Ngoài ra, `DEFAULT` thường được coi là một ràng buộc giá trị mặc định.
- Ưu điểm của constraint so với trigger:
  - Thực thi nhanh hơn và dùng ít tài nguyên hơn.
  - Cấu trúc rõ ràng, dễ đọc, dễ bảo trì.
  - Kiểm tra dữ liệu ngay khi thao tác, giúp phát hiện lỗi sớm.
  - Ít rủi ro lỗi logic hơn vì không cần viết mã thủ tục.
- Nhược điểm của constraint so với trigger:
  - Chỉ xử lý được các điều kiện đơn giản.
  - Không thể thực hiện logic nghiệp vụ phức tạp như tính toán, ghi log, hoặc gọi nhiều bảng.
  - Không thể thay đổi dữ liệu khác ngoài dòng hiện tại một cách linh hoạt.
- Ví dụ khác biệt:
  - `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, `UNIQUE`, `CHECK` là các constraint điển hình.
  - `DEFAULT` cũng là một dạng ràng buộc giá trị mặc định.
  - Nếu muốn chỉ đơn giản là ngăn `DonGia < 0`, ta nên dùng `CHECK` hoặc constraint.
  - Nếu cần gán `DonGiaBan` tự động khi dữ liệu không hợp lệ, trigger phù hợp hơn.
- Tóm lại:
  - Constraint: khai báo dữ liệu hợp lệ, chạy nhanh, cấu trúc rõ ràng.
  - Trigger: logic tự động sau khi thao tác, linh hoạt nhưng khó kiểm soát hơn.

### 2.8 Nếu không có constraint thì có được không?
- Về mặt kỹ thuật, vẫn có thể thiết kế một CSDL không dùng constraint.
- Tuy nhiên, khi không có constraint thì dữ liệu phải được đảm bảo bằng phương thức khác, như:
  - kiểm tra ở ứng dụng trước khi INSERT/UPDATE,
  - dùng stored procedure hoặc trigger để kiểm tra và sửa dữ liệu,
  - thực hiện kiểm tra thủ công hoặc qua batch job định kỳ,
  - dùng ETL/validation pipeline khi nhập dữ liệu từ nguồn khác.
- Các tính chất dữ liệu cần duy trì khi không có constraint:
  1. **Toàn vẹn tham chiếu (referential integrity)**: dữ liệu con phải luôn trỏ tới dữ liệu cha hợp lệ.
  2. **Tính duy nhất (uniqueness)**: mỗi bản ghi khóa chính phải độc nhất, không trùng lặp.
  3. **Tính không rỗng (non-nullability)**: các cột quan trọng không được phép là NULL nếu nghiệp vụ yêu cầu.
  4. **Tính nhất quán (consistency)**: dữ liệu phải thỏa mãn các quy tắc nghiệp vụ và không mâu thuẫn.
  5. **Tính chính xác (validity)**: giá trị phải nằm trong khoảng chấp nhận được, ví dụ `DonGia >= 0`, `SoLuong > 0`.
- Nếu không có constraint, rủi ro sẽ tăng:
  - dữ liệu trùng, tham chiếu hỏng, NULL sai chỗ,
  - truy vấn trả về kết quả không đúng,
  - khó xác định lỗi ở đâu vì kiểm tra bị phân tán giữa nhiều lớp.
- Do đó, nếu không dùng constraint, cần có thêm:
  - quy tắc kiểm tra dữ liệu rõ ràng,
  - logging và báo cáo lỗi khi dữ liệu không hợp lệ,
  - test dữ liệu định kỳ để phát hiện và sửa lỗi.

## 3. CRUD và vấn đáp dự kiến

### 3.1 CREATE (INSERT)
- Giáo viên có thể hỏi:
  - "Khi thêm hóa đơn mới, cần kiểm tra điều gì?"
  - "Tại sao phải thêm `MaKH` vào bảng `HoaDon`?"
- Trả lời:
  - Cần đảm bảo `MaHD` không trùng, `MaKH` phải tồn tại trong `KhachHang`.
  - `MaKH` dùng để xác định khách hàng mua hàng.
  - Nếu bỏ `MaKH`, hóa đơn sẽ mất quan hệ với khách hàng.

### 3.2 READ (SELECT)
- Câu hỏi:
  - "Giải thích sự khác nhau giữa INNER JOIN và LEFT JOIN."
  - "Tại sao cần `COUNT(DISTINCT hd.MaHD)` trong câu truy vấn?"
- Trả lời:
  - `INNER JOIN` chỉ lấy bản ghi có liên kết ở cả hai bảng.
  - `LEFT JOIN` giữ tất cả bản ghi bảng trái và lấy dữ liệu bảng phải nếu tồn tại.
  - `COUNT(DISTINCT hd.MaHD)` tránh đếm cùng một hóa đơn nhiều lần khi bảng `CTHD` có nhiều dòng cho một hóa đơn.

### 3.3 UPDATE
- Câu hỏi:
  - "Nếu UPDATE không có WHERE sẽ ra sao?"
  - "Tại sao cần cập nhật DonGiaBan trong `CTHD` khi giảm giá `SanPham`?"
- Trả lời:
  - Không có `WHERE` sẽ đổi toàn bộ dòng trong bảng, có thể gây sai dữ liệu.
  - `DonGiaBan` trong `CTHD` phản ánh giá bán từng chi tiết. Nếu chỉ cập nhật `SanPham`, dữ liệu cũ trong `CTHD` sẽ không nhất quán.

### 3.4 DELETE
- Câu hỏi:
  - "Vì sao phải xóa dữ liệu chi tiết (`CTHD`) trước khi xóa `SanPham`?"
  - "Nếu xóa khách hàng có hóa đơn thì xảy ra gì?"
- Trả lời:
  - Do `CTHD.MaSP` là khóa ngoại tham chiếu `SanPham.MaSP`; xóa cha trước sẽ vi phạm ràng buộc.
  - Nếu xóa khách hàng có hóa đơn, nếu không có trigger hoặc FK, sẽ còn hóa đơn mồ côi hoặc lỗi nếu FK bị thiết lập nghiêm ngặt.

## 4. Truy vấn (Query)

### 4.1 Truy vấn 1 bảng
- Câu hỏi:
  - "Lọc sản phẩm theo `DonGia > 500` có ý nghĩa gì?"
  - "Nếu cột `DonGia` có NULL thì `WHERE DonGia > 500` như thế nào?"
- Trả lời:
  - Chỉ lấy sản phẩm có giá lớn hơn 500.
  - `NULL` không thỏa, nên bản ghi `NULL` sẽ bị loại.

### 4.2 Truy vấn nhiều bảng và JOIN
- Câu hỏi:
  - "Tại sao cần JOIN `KhachHang`, `HoaDon`, `CTHD`, `SanPham`?"
  - "Khi nào dùng `INNER JOIN` thay vì `LEFT JOIN`?"
- Trả lời:
  - Để lấy thông tin khách hàng, hóa đơn và sản phẩm liên quan cùng lúc.
  - Dùng `INNER JOIN` khi chỉ cần bản ghi có liên kết đầy đủ; dùng `LEFT JOIN` nếu muốn giữ bảng trái ngay cả khi không có liên kết.

### 4.3 GROUP BY và HAVING
- Câu hỏi:
  - "Hàm `SUM` cần `GROUP BY` vì sao?"
  - "Phân biệt `WHERE` và `HAVING`."
- Trả lời:
  - `SUM` nhóm dữ liệu theo cột, nên cần `GROUP BY` cột không thuộc hàm tổng hợp.
  - `WHERE` lọc trước khi GROUP; `HAVING` lọc sau khi nhóm.

### 4.4 Sub-query
- Câu hỏi:
  - "NOT EXISTS và NOT IN khác nhau ra sao?"
  - "Vì sao dùng sub-query để tìm sản phẩm chưa bán?"
- Trả lời:
  - `NOT EXISTS` kiểm tra từng dòng con, an toàn với `NULL`; `NOT IN` có thể gặp vấn đề với giá trị `NULL`.
  - Sub-query giúp tìm cột `MaSP` không xuất hiện trong chi tiết hóa đơn.

## 5. Transaction và vấn đáp dự kiến

### 5.1 Khái niệm transaction
- Câu hỏi:
  - "Transaction là gì?"
  - "ACID gồm những yếu tố nào?"
  - "Tính tường minh trong transaction là gì?"
- Trả lời:
  - Transaction là một đơn vị công việc nguyên tử trên DB.
  - ACID: Atomicity, Consistency, Isolation, Durability.
  - Tính tường minh nghĩa là phải chỉ rõ ranh giới transaction bằng `BEGIN TRANSACTION`, `COMMIT`, `ROLLBACK`.
    + Không nên để DBMS tự động ngầm xử lý transaction khi thao tác nhiều lệnh liên quan.
    + Việc chỉ rõ giúp dễ hiểu, dễ kiểm soát và đảm bảo rollback khi lỗi.

### 5.1.1 Tính tường minh trong Transaction
- Câu hỏi:
  - "Vì sao nên dùng BEGIN TRANSACTION, COMMIT, ROLLBACK rõ ràng?"
- Trả lời:
  - Giúp biết chính xác khi nào bắt đầu và kết thúc một đơn vị công việc.
  - Tránh trường hợp một phần dữ liệu đã thay đổi nhưng phần còn lại thất bại.
  - Khi dùng transaction ngầm (implicit), khó debug và dễ bỏ sót rollback.

### 5.1.2 Isolation và các mức độ cách ly
- Câu hỏi:
  - "Isolation là gì?"
  - "Các mức độ isolation khác nhau như thế nào?"
- Trả lời:
  - Isolation đảm bảo các transaction chạy đồng thời không gây nhiễu lẫn nhau.
  - Các mức độ cơ bản:
    + Read Uncommitted: cho phép đọc dữ liệu chưa commit, có thể xảy ra dirty read.
    + Read Committed: chỉ đọc dữ liệu đã commit, tránh dirty read.
    + Repeatable Read: đảm bảo cùng một truy vấn trong transaction đọc được giá trị không thay đổi, tránh nonrepeatable read.
    + Serializable: mức cao nhất, ngăn cả phantom read và nonrepeatable read, nhưng có thể chậm hơn.
  - Trong bài tập, nếu nhiều user sửa giá sản phẩm hoặc thêm hoá đơn cùng lúc, isolation giúp ngăn xung đột và dữ liệu không nhất quán.

### 5.2 Ví dụ trong bài tập
- Câu hỏi:
  - "Tại sao phải dùng transaction khi thêm khách hàng và hóa đơn cùng lúc?"
  - "Rollback có tác dụng gì?"
- Trả lời:
  - Nếu thêm khách hàng thành công nhưng thêm hóa đơn lỗi, transaction cho phép hoàn tác lại toàn bộ.
  - `ROLLBACK` đưa dữ liệu về trạng thái trước khi transaction bắt đầu.

### 5.3 Khi nào cần ROLLBACK
- Câu hỏi:
  - "Tại sao trong thủ tục giảm giá `Laptop`, cần kiểm tra giá sau giảm?"
  - "Nếu không rollback thì sao?"
- Trả lời:
  - Kiểm tra để tránh giá bán xuống dưới ngưỡng nghiệp vụ.
  - Nếu không rollback, `SanPham` đã giảm nhưng `CTHD` và dữ liệu khác có thể không đồng bộ hoặc sai.

### 5.4 Tính toàn vẹn dữ liệu
- Câu hỏi:
  - "Transaction giúp bảo toàn toàn vẹn như thế nào?"
- Trả lời:
  - Transaction đảm bảo tất cả thay đổi thành công hoặc không thay đổi gì.
  - Giữ dữ liệu nhất quán giữa bảng cha và bảng con.

## 6. Trigger và vấn đáp dự kiến

### 6.1 Khái niệm trigger
- Câu hỏi:
  - "Trigger là gì và khi nào dùng?"
- Trả lời:
  - Trigger là thủ tục được thực thi tự động khi có sự kiện INSERT/UPDATE/DELETE.
  - Dùng khi cần kiểm tra hoặc tự động cập nhật, bảo toàn dữ liệu.

### 6.2 Trigger trong bài tập
- `trg_CheckDonGia`: ngăn `DonGia < 0`.
- `trg_DefaultDonGiaBan`: gán giá bán khi nhập 0.
- `trg_PreventDeleteKhachHang`: ngăn xóa khách hàng có hóa đơn.
- `trg_AutoUpdateNgayLapHD`: cập nhật ngày khi sửa hóa đơn.
- `trg_DeleteHoaDonIfNoCTHD`: xóa hóa đơn rỗng sau khi xóa toàn bộ chi tiết.

### 6.3 Câu hỏi thường gặp
- "Trigger nên dùng hay không?"
- "Trigger khác gì với stored procedure?"
- "Trigger có thể gây chậm hệ thống không?"

### 6.4 Trả lời mẫu
- Nếu dùng trigger quá nhiều, có thể khó quản lý và debug.
- Trigger tự động, còn stored procedure phải được gọi rõ ràng.
- Trigger có thể làm chậm nếu xử lý nhiều bản ghi hoặc logic phức tạp.

## 7. Một số câu hỏi mở rộng để thể hiện am hiểu

- "Cấu trúc bảng `CTHD` dùng khóa chính kép vì sao?"
  - Vì mỗi hóa đơn có thể có nhiều sản phẩm, cặp `(MaHD, MaSP)` xác định duy nhất mỗi dòng chi tiết.

- "Tại sao `CTHD` cần cả `MaKH` và `MaHD`?"
  - `MaKH` giúp truy vấn và kiểm tra toàn vẹn khi cần, mặc dù `MaHD` đã liên kết đến `KhachHang` qua bảng `HoaDon`.

- "Dữ liệu mẫu nên chèn trước hay sau khi tạo ràng buộc?"
  - Nên tạo bảng và ràng buộc trước, sau đó chèn dữ liệu để ràng buộc được kiểm tra ngay.

- "Nếu không có `CHECK` hoặc trigger, dữ liệu có thể sai như thế nào?"
  - Có thể nhập giá âm, số lượng âm, hoặc xóa khách hàng khi còn hóa đơn.

- "Làm sao để đảm bảo hiệu năng khi truy vấn?"
  - Dùng chỉ mục trên cột được JOIN và lọc, tránh truy vấn trên toàn bộ bảng không cần thiết.

## 8. Kết luận

- Đáp án cần thể hiện cả:
  - hiểu rõ mục đích mỗi bảng,
  - vai trò của ràng buộc,
  - điểm khác nhau giữa các loại truy vấn,
  - lý do dùng transaction và trigger.
- Học sinh nên trả lời bằng cách nhấn mạnh "toàn vẹn dữ liệu" và "tính nhất quán giữa bảng cha và bảng con".

## 9. Ví dụ câu hỏi giáo viên và trả lời mẫu

### 9.1 Câu hỏi về bảng và quan hệ
- "Vì sao `HoaDon` cần trường `MaKH`?"
  - Trả lời: vì `MaKH` liên kết hóa đơn với khách hàng, giúp xác định ai mua và truy vấn thông tin khách hàng.
- "Cặp khóa chính `(MaHD, MaSP)` trong `CTHD` có ý nghĩa gì?"
  - Trả lời: mỗi hóa đơn có thể chứa nhiều sản phẩm, nên cặp này xác định duy nhất mỗi dòng chi tiết.

### 9.2 Câu hỏi về ràng buộc và toàn vẹn dữ liệu
- "Khóa ngoại khác khóa chính như thế nào?"
  - Trả lời: khóa chính xác định duy nhất dòng trong một bảng, khóa ngoại liên kết dữ liệu giữa hai bảng.
- "Nếu bỏ `NOT NULL` thì sẽ xảy ra vấn đề gì?"
  - Trả lời: cột có thể nhận `NULL`, gây lỗi khi tính toán như tổng doanh thu hoặc lọc dữ liệu.
- "Không dùng constraint thì dữ liệu cần đảm bảo những tính chất nào?"
  - Trả lời: cần đảm bảo toàn vẹn tham chiếu, tính duy nhất, tính không rỗng, tính nhất quán và tính chính xác.

### 9.3 Câu hỏi về truy vấn
- "Khi nào dùng `JOIN` và khi nào dùng sub-query?"
  - Trả lời: dùng `JOIN` khi cần kết hợp hai bảng cùng lúc; dùng sub-query khi cần kiểm tra điều kiện tồn tại hoặc lọc theo tập con.
- "Phân biệt `WHERE` và `HAVING` trong GROUP BY."
  - Trả lời: `WHERE` lọc trước khi nhóm, `HAVING` lọc sau khi nhóm.

### 9.4 Câu hỏi về transaction
- "Tại sao phải dùng `BEGIN TRANSACTION` và `COMMIT`?"
  - Trả lời: để đảm bảo các thao tác liên quan là một đơn vị nguyên tử; nếu có lỗi thì rollback về trạng thái ban đầu.
- "Isolation là gì và tại sao quan trọng?"
  - Trả lời: isolation xác định cách các transaction cùng chạy đồng thời không ảnh hưởng nhau, giúp tránh dirty read, nonrepeatable read và phantom read.

### 9.5 Câu hỏi về trigger
- "Trigger khác constraint ở điểm nào?"
  - Trả lời: constraint kiểm tra dữ liệu đơn giản và nhanh, trigger thực hiện logic phức tạp sau khi thao tác dữ liệu xảy ra.
- "Khi nào nên dùng trigger cho `CTHD`?"
  - Trả lời: khi cần gán giá bán tự động hoặc xử lý dữ liệu phức tạp mà constraint không làm được.

  Những điểm cần lưu ý
GO

Nếu chạy trong SSMS hoặc sqlcmd thì tốt.
Nếu dùng client khác không hiểu GO, cần tách batch hoặc xóa GO.
trg_AutoUpdateNgayLapHD

Mỗi khi cập nhật HoaDon, trigger sẽ đặt lại NgayLapHD thành ngày hiện tại.
Đây là hành vi logic, không phải lỗi cú pháp, nhưng nên biết vì có thể thay đổi dữ liệu không mong muốn.
trg_DefaultDonGiaBan

Trigger chỉ xử lý khi DonGiaBan = 0.
Nếu người dùng cố gắng chèn NULL thì vẫn sẽ lỗi vì cột DonGiaBan là NOT NULL.
sp_GiamGiaLaptopVaCapNhatCTHD

Nếu không tìm thấy sản phẩm Laptop, biến @DonGiaMoi sẽ là NULL; điều kiện IF @DonGiaMoi < 500 không thực hiện rollback.
Với dữ liệu hiện tại, Laptop tồn tại nên không gây lỗi, nhưng đây là điểm logic cần lưu ý.
