# HƯỚNG DẪN KIỂM THỬ HỒ SƠ ỨNG VIÊN VÀ CHAT HR - ỨNG VIÊN

## Điều kiện bắt buộc
- HR phải có doanh nghiệp được gắn với tài khoản HR. Tài khoản mẫu `hr@dtsoft.vn` đã được gắn với DTSoft.
- Phải có ít nhất một tin tuyển dụng ở trạng thái `APPROVED`.
- Ứng viên phải đăng nhập và nhấn **Ứng tuyển** thành công. Chỉ khi đó hồ sơ mới xuất hiện trong danh sách HR và mới có cuộc trao đổi theo hồ sơ.

## Quy trình kiểm thử
1. Chạy `INSTALL_DEPENDENCIES.bat`, sau đó `RUN_WINDOWS.bat`.
2. Đăng nhập ứng viên: `candidate@dtsoft.vn` / `Candidate@123`.
3. Hoàn thiện hồ sơ, tải CV PDF (nếu có), vào mục Việc làm.
4. Mở một tin đã duyệt, nhấn **Ứng tuyển vị trí này**. Phải nhận thông báo ứng tuyển thành công.
5. Đăng xuất; đăng nhập HR: `hr@dtsoft.vn` / `Hr@123456`.
6. Trong Quản lý tuyển dụng > Hồ sơ ứng tuyển, chọn **Xem hồ sơ**. Kiểm tra thông tin cá nhân, học vấn, kỹ năng, CV và CV lúc ứng tuyển.
7. Chọn **Mở chat**, nhập tin nhắn và nhấn Gửi.
8. Đăng xuất; đăng nhập lại ứng viên. Trong Hồ sơ đã ứng tuyển, chọn **Xem chi tiết & lịch sử**, trả lời HR.
9. Đăng nhập HR và bấm **Mở chat** hoặc **Làm mới tin nhắn** để xem phản hồi.
10. Cập nhật trạng thái hoặc tạo lịch phỏng vấn; ứng viên kiểm tra thông báo và lịch sử.

## Nếu HR không thấy hồ sơ
- Kiểm tra ứng viên đã thực sự ứng tuyển thành công chưa.
- Kiểm tra tin tuyển dụng có trạng thái Đã duyệt chưa.
- Đăng nhập đúng tài khoản HR được gắn với doanh nghiệp đã đăng tin.
- Nhấn Ctrl+F5 và nút Làm mới trong trang quản lý.
- Nếu vẫn lỗi, chụp ảnh thông báo trên trang và cửa sổ CMD để kiểm tra API.

## Lưu ý
Chat lưu theo từng hồ sơ ứng tuyển, không phải chat tự do theo email. Tin nhắn được lưu vào `data/store.json`; thông báo mới xuất hiện trong ứng dụng khi người nhận đăng nhập hoặc tải lại trang.
