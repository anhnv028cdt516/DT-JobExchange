# Hướng dẫn HR và ứng viên – v1.5

## 1. HR xem hồ sơ ứng viên
1. Đăng nhập tài khoản HR.
2. Mở mục **Quản lý**.
3. Trong bảng **Hồ sơ ứng tuyển**, chọn **Xem hồ sơ** ở ứng viên cần xem.
4. HR xem thông tin liên hệ, học vấn, kinh nghiệm, kỹ năng, giới thiệu, CV hiện tại và CV đã nộp.
5. Hệ thống tự ghi nhật ký sự kiện HR đã xem hồ sơ và tạo thông báo cho ứng viên.

HR chỉ xem hồ sơ thuộc các tin tuyển dụng của doanh nghiệp được gắn với tài khoản HR. Admin có quyền quản trị.

## 2. HR và ứng viên trao đổi
1. HR chọn **Nhắn tin** trong dòng ứng viên, hoặc mở **Xem hồ sơ**.
2. Ứng viên đăng nhập, vào **Hồ sơ & ứng tuyển**.
3. Chọn **Xem chi tiết & lịch sử** ở hồ sơ tương ứng.
4. Nhập nội dung ở phần **Trao đổi với nhà tuyển dụng** rồi chọn **Gửi tin nhắn**.
5. Bên nhận thấy thông báo trong ứng dụng và mở cuộc trao đổi theo hồ sơ đó.

Mỗi tin nhắn lưu người gửi, vai trò, người nhận, nội dung và thời gian gửi. Tin nhắn tối đa 3.000 ký tự.

## 3. Nhật ký hoạt động
Hệ thống lưu các sự kiện gắn với hồ sơ ứng tuyển:
- Ứng viên nộp hồ sơ.
- HR xem hồ sơ.
- Ứng viên cập nhật hồ sơ hoặc CV.
- HR hoặc ứng viên gửi tin nhắn.
- HR thay đổi trạng thái hồ sơ.
- HR tạo lịch phỏng vấn.

Cả HR và ứng viên có thể xem nhật ký liên quan đến hồ sơ ứng tuyển của mình. Nhật ký được sắp xếp theo thời gian.

## 4. Luồng kiểm thử
1. Đăng nhập ứng viên `candidate@dtsoft.vn` / `Candidate@123` và ứng tuyển một tin đã duyệt.
2. Đăng xuất, đăng nhập HR `hr@dtsoft.vn` / `Hr@123456`.
3. Mở Quản lý → Hồ sơ ứng tuyển → Xem hồ sơ.
4. Gửi một tin nhắn cho ứng viên.
5. Đăng xuất, đăng nhập lại ứng viên; mở thông báo và hồ sơ ứng tuyển để xem tin nhắn.
6. Trả lời ứng viên.
7. Đăng nhập HR, kiểm tra tin nhắn và nhật ký hoạt động.
8. HR cập nhật trạng thái hoặc tạo lịch phỏng vấn; ứng viên kiểm tra thông báo và lịch sử.

## 5. Dữ liệu và nâng cấp
Bản chạy mặc định lưu dữ liệu JSON trong `data/store.json`. Khi khởi động, ứng dụng tự bổ sung `messages`, `application_activity` và bộ đếm ID nếu chưa có. Không xóa các mảng dữ liệu hiện có. Trước khi nâng cấp, nên sao lưu toàn bộ thư mục `data` và `uploads`.
