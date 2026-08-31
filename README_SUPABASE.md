# Flashcard + Supabase

## Cài đặt

1. Tạo project tại Supabase.
2. Supabase -> SQL Editor -> chạy `supabase.sql`.
3. Supabase -> Project Settings -> API.
4. Mở `config.js` và điền:
   - `SUPABASE_URL`
   - `SUPABASE_ANON_KEY`
5. Upload các file lên GitHub Pages.
6. Đăng nhập Admin -> Quản lý Unit -> chọn lớp -> đổi Biệt danh lớp -> Lưu.

## Kết quả

Biệt danh được lưu trong database, không chỉ trong trình duyệt.
Học viên ở thiết bị khác sẽ nhận tên mới khi tải dữ liệu.
Realtime cũng được bật để các trang đang mở có thể cập nhật.

Mã lớp thật (1..12) không thay đổi.

## Bảo mật

Không đưa Service Role Key vào frontend/GitHub.
SQL hiện tại mở INSERT/UPDATE cho anon để chạy thử. Đây là bản demo.
Khi dùng thật, nên chuyển xác thực Admin sang Supabase Auth và giới hạn RLS chỉ cho Admin.
