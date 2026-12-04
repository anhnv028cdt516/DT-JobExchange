# Bộ ca kiểm thử DT-JobExchange

| Mã | Chức năng | Dữ liệu/thao tác | Kết quả mong đợi |
|---|---|---|---|
| TC-01 | Đăng nhập hợp lệ | hr@dtsoft.vn / Hr@123456 | Đăng nhập, vào Dashboard HR |
| TC-02 | Đăng nhập sai | Sai mật khẩu | Báo lỗi, không cấp token |
| TC-03 | Đăng ký | Email hợp lệ, mật khẩu >= 8 ký tự | Tạo tài khoản Candidate |
| TC-04 | Email trùng | Dùng email đã tồn tại | Báo email đã sử dụng |
| TC-05 | Tìm kiếm | Từ khóa Backend, địa điểm Hà Nội | Trả tin phù hợp |
| TC-06 | Lọc hình thức | Chọn REMOTE | Chỉ hiện tin từ xa |
| TC-07 | Đăng tin thiếu trường | Bỏ trống tiêu đề | Không lưu, báo validation |
| TC-08 | HR đăng tin | Đủ dữ liệu | Tin ở trạng thái PENDING |
| TC-09 | HR sửa tin | Cập nhật nội dung tin của mình | Lưu thay đổi |
| TC-10 | HR đóng tin | Đóng tin của mình | Tin chuyển CLOSED |
| TC-11 | Admin duyệt tin | Duyệt tin PENDING | Tin chuyển APPROVED, xuất hiện ở trang việc làm |
| TC-12 | Candidate cập nhật hồ sơ | Nhập kỹ năng, học vấn | Hồ sơ được lưu |
| TC-13 | Upload PDF hợp lệ | PDF dưới 5MB | Lưu đường dẫn CV |
| TC-14 | Upload sai định dạng | Tệp .exe | Từ chối tải lên |
| TC-15 | Upload quá dung lượng | Tệp trên 5MB | Báo giới hạn dung lượng |
| TC-16 | Ứng tuyển | Candidate ứng tuyển tin đã duyệt | Tạo hồ sơ SUBMITTED |
| TC-17 | Ứng tuyển trùng | Nộp lại cùng tin | Báo đã ứng tuyển |
| TC-18 | Theo dõi hồ sơ | Mở lịch sử ứng tuyển | Hiện trạng thái hiện tại |
| TC-19 | HR xem hồ sơ | Đăng nhập HR | Chỉ xem hồ sơ thuộc tin công ty |
| TC-20 | Cập nhật trạng thái | Chuyển VIEWED | Trạng thái cập nhật |
| TC-21 | Lên lịch phỏng vấn | Có thời gian và địa điểm | Tạo lịch, hồ sơ chuyển INTERVIEW |
| TC-22 | Thống kê | Mở dashboard HR/Admin | Số liệu tổng hợp hiển thị |
| TC-23 | Phân quyền | Candidate gọi API tạo tin | HTTP 403 |
| TC-24 | API không token | Gọi API yêu cầu đăng nhập | HTTP 401 |
| TC-25 | Responsive | Màn hình 390px | Bố cục không tràn ngang |
| TC-26 | In tin | Ctrl+P | Ẩn điều hướng, hiển thị nội dung in |
| TC-27 | Tin hết hạn/đóng | Truy cập tin CLOSED | Không xuất hiện trong danh sách công khai |
| TC-28 | Chống SQL injection | Nhập chuỗi ký tự SQL ở ô tìm kiếm | Không thực thi lệnh SQL |
| TC-29 | Kiểm tra dữ liệu bền vững | Khởi động lại server | Dữ liệu JSON vẫn còn |
| TC-30 | Health check | GET /api/health | HTTP 200, status running |

**Lưu ý:** Đây là test case và kết quả mong đợi, chưa phải biên bản kết quả đã thực thi. Điền PASS/FAIL, ngày chạy, người kiểm thử và bằng chứng sau khi chạy thực tế.

| TC-31 | Hồ sơ sau đăng ký | Đăng ký ứng viên mới | Tự tạo hồ sơ rỗng, đăng nhập ngay và mở Dashboard ứng viên |
| TC-32 | Xem/chỉnh sửa hồ sơ | Mở Dashboard, cập nhật họ tên, điện thoại, học vấn, kinh nghiệm, kỹ năng | Hiển thị hồ sơ cá nhân và lưu thay đổi |
| TC-33 | Lịch sử trạng thái | HR lần lượt cập nhật VIEWED, INTERVIEW, PASSED hoặc REJECTED | Ứng viên xem được trạng thái hiện tại và từng mốc lịch sử |
| TC-34 | Thông báo lịch phỏng vấn | HR tạo lịch phỏng vấn cho hồ sơ | Ứng viên nhận thông báo có thời gian, địa điểm/link; xem chi tiết lịch |
| TC-35 | Đánh dấu thông báo | Ứng viên đánh dấu một hoặc tất cả thông báo đã đọc | Trạng thái đã đọc được lưu sau khi tải lại |
| TC-36 | Chi tiết hồ sơ ứng tuyển | Ứng viên chọn “Xem chi tiết & lịch sử” | Hiện vị trí, ngày nộp, trạng thái, lịch sử, lịch phỏng vấn và CV đã nộp |


## v1.5 – HR và ứng viên trao đổi
- HR chỉ xem được hồ sơ thuộc tin tuyển dụng của doanh nghiệp mình.
- HR xem hồ sơ, thông tin liên hệ và CV của ứng viên đã ứng tuyển.
- Ứng viên và HR gửi/nhận tin nhắn theo đúng hồ sơ ứng tuyển.
- Tin nhắn tạo thông báo cho bên nhận và lưu thời gian/người gửi.
- Nhật ký ghi nhận nộp hồ sơ, xem hồ sơ, sửa hồ sơ/CV, gửi tin nhắn, đổi trạng thái và tạo lịch phỏng vấn.
- Tài khoản HR khác không thể truy cập hồ sơ, tin nhắn hoặc lịch phỏng vấn của doanh nghiệp không thuộc quyền quản lý.
