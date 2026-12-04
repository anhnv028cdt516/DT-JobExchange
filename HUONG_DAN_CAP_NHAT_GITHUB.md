# Công cụ cập nhật DT-JobExchange lên GitHub (Windows)

## Cách chạy
1. Giải nén dự án.
2. Mở thư mục `v17src` (thư mục có `package.json`).
3. Nhấp đúp `GITHUB_UPLOADER.bat`.
4. Kiểm tra URL repository và branch `main`.
5. Chọn **Kiểm tra Git**, sau đó **CẬP NHẬT / PUSH**.
6. Công cụ sẽ tự fetch và hợp nhất lịch sử branch trên GitHub trước khi push (không dùng force push). Nếu có xung đột nội dung, công cụ dừng để tránh ghi đè; cần xử lý xung đột rồi chạy lại.
7. Khi Git yêu cầu xác thực, đăng nhập trên trình duyệt bằng tài khoản có quyền ghi vào repository.

## Bảo mật tài khoản
- Công cụ **không có ô mật khẩu** và không lưu mật khẩu/token.
- GitHub không hỗ trợ dùng mật khẩu tài khoản để xác thực Git qua HTTPS.
- Dùng Git Credential Manager (thường được cài cùng Git for Windows) hoặc GitHub CLI (`gh auth login --web`).
- Không ghi Personal Access Token vào `.bat`, `.ps1`, mã nguồn, README hoặc commit.
- Nếu gặp HTTP 403, kiểm tra tài khoản đang đăng nhập và quyền Write/Admin đối với repository. Xóa credential GitHub cũ trong Windows Credential Manager rồi thử lại.

## Điều kiện
- Windows 10/11
- Git for Windows
- Thư mục dự án phải chứa `package.json`
- Tài khoản GitHub có quyền push vào repository đích

## Lưu ý
Công cụ thực hiện `git init` (nếu cần), đặt branch, cấu hình remote, `git add -A`, commit khi có thay đổi, `git fetch`, hợp nhất `origin/<branch>` (kể cả lịch sử ban đầu không liên quan) rồi mới `git push`. Công cụ không force-push và không tự ghi đè lịch sử trên GitHub. Công cụ không tự triển khai website lên GitHub Pages/hosting.
Hãy rà soát `.gitignore` để không đưa `.env`, `node_modules`, file tải lên hoặc dữ liệu cá nhân lên repository.
