# Kiến trúc và phạm vi kỹ thuật

## Kiến trúc 3 tầng
- Presentation: HTML/CSS/JavaScript responsive, trình duyệt PC và mobile, chế độ in A4.
- Application: Node.js + Express REST API, JWT authentication, RBAC, upload CV PDF qua Multer.
- Data: JSON file store cho demo chạy độc lập; MySQL 8.0 DDL 6 bảng được cung cấp trong `database/dt_jobexchange.sql`.

## Mô hình dữ liệu
`users` 1–1 `companies` (tài khoản HR), `users` 1–1 `candidate_profiles`, `companies` 1–N `job_postings`, `job_postings` 1–N `applications`, `candidate_profiles` 1–N `applications`, `applications` 1–N `interviews`.

## Bảo mật trong bản demo
Mật khẩu hash bcrypt; token JWT hết hạn sau 8 giờ; kiểm tra role ở API; giới hạn CV PDF 5MB. Bản demo chạy cục bộ, chưa phải cấu hình production: cần đổi JWT secret, bổ sung HTTPS, rate limiting, logging, backup, kiểm tra virus tệp và triển khai adapter MySQL trước khi vận hành chính thức.


### Trao đổi và nhật ký ứng tuyển (v1.5)
- `messages`: lưu nội dung trao đổi gắn với `application_id`, người gửi/người nhận và thời điểm gửi.
- `application_activity`: nhật ký thao tác gắn với hồ sơ ứng tuyển, gồm actor, vai trò, loại sự kiện, nội dung và thời điểm.
- Quyền truy cập được kiểm tra theo ứng viên sở hữu hồ sơ hoặc HR sở hữu doanh nghiệp của tin tuyển dụng; Admin có quyền quản trị.
- Thông báo nội bộ được tạo cho tài khoản nhận khi có hồ sơ mới, tin nhắn, HR xem hồ sơ, đổi trạng thái hoặc lịch phỏng vấn.
