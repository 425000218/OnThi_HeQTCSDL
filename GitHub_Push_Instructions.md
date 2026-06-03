# Hướng dẫn dùng Git để đẩy project lên GitHub

Giả sử bạn đang ở trong thư mục dự án:
`d:\LEARN_OLDLAP\OnThi_HeQTCSDL`

## 1. Mở terminal và di chuyển vào thư mục dự án
```powershell
cd d:\LEARN_OLDLAP\OnThi_HeQTCSDL
```

## 2. Kiểm tra trạng thái git hiện tại
```powershell
git status
```

## 3. Nếu chưa có repository Git, khởi tạo git
```powershell
git init
```

## 4. Thêm tất cả file vào staging
```powershell
git add .
```

## 5. Commit thay đổi
```powershell
git commit -m "Add SQL project files and Vande_SQL.md"
```

## 6. Thêm remote GitHub
Thay `<your-username>` và `<repo-name>` bằng thông tin của bạn.
```powershell
git remote add origin https://github.com/<your-username>/<repo-name>.git
```

## 7. Đổi nhánh chính về `main` (hoặc `master` nếu repo dùng branch này)
```powershell
git branch -M main
```

## 8. Đẩy lên GitHub
```powershell
git push -u origin main
```

## 9. Nếu đã có remote và chỉ cần cập nhật lần sau
```powershell
git add .
git commit -m "Update SQL files and documentation"
git push
```

## Ghi chú bổ sung
- Nếu GitHub của bạn dùng SSH, dùng URL SSH:
```powershell
git remote add origin git@github.com:<your-username>/<repo-name>.git
```
- Nếu bạn chưa cấu hình tên và email Git, chạy:
```powershell
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```
- Nếu GitHub repo dùng nhánh `master`, hãy thay `main` bằng `master`.
