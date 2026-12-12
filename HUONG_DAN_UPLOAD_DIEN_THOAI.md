# Hướng dẫn đưa LoveTown 3.0 lên mạng bằng điện thoại

Bạn có thể thao tác bằng Safari/Chrome trên iPhone hoặc Android. Không cần cài Node.js trên điện thoại.

## Phần A — Đưa mã nguồn lên GitHub
1. Mở https://github.com và đăng nhập hoặc tạo tài khoản.
2. Nhấn dấu **+** → **New repository**. Đặt tên `lovetown-3`, chọn **Private** nếu chưa muốn công khai mã nguồn, rồi tạo repository.
3. Mở repository vừa tạo → **Add file** → **Upload files**.
4. Giải nén `LoveTown_3.0_Source.zip` trên điện thoại trước khi tải lên. Chọn toàn bộ nội dung bên trong thư mục `LoveTown_2.0` (các mục `src`, `supabase`, `index.html`, `package.json`, `README.md`...), không tải file ZIP làm một file duy nhất.
5. Đảm bảo KHÔNG tải `.env` hoặc bất kỳ khóa `service_role` nào lên GitHub. Chỉ `.env.example` được phép có mặt.
6. Nhấn **Commit changes** để lưu mã nguồn.

> Nếu giao diện GitHub trên điện thoại không cho chọn nhiều file/thư mục, mở GitHub bằng trình duyệt và bật **Request Desktop Website / Trang web cho máy tính**, hoặc dùng ứng dụng quản lý Git có hỗ trợ upload thư mục.

## Phần B — Tạo backend Supabase
1. Mở https://supabase.com/dashboard → tạo project mới.
2. Mở **SQL Editor** → **New query**.
3. Mở file `supabase/schema.sql` trong mã nguồn, sao chép toàn bộ nội dung và dán vào SQL Editor → **Run**.
4. Vào **Project Settings → API** (hoặc mục API Keys theo giao diện hiện tại). Sao chép **Project URL** và **publishable/anon key**.
5. Tuyệt đối KHÔNG dùng `service_role` / secret key trong website.

## Phần C — Deploy bằng Vercel
1. Mở https://vercel.com/new và đăng nhập bằng GitHub.
2. Chọn repository `lovetown-3` → **Import**.
3. Framework chọn **Vite** (thường Vercel tự nhận). Build Command: `npm run build`; Output Directory: `dist`.
4. Trong **Environment Variables**, thêm hai biến:
   - `VITE_SUPABASE_URL` = Project URL của Supabase.
   - `VITE_SUPABASE_ANON_KEY` = publishable/anon key của Supabase.
5. Chọn **Deploy** và đợi Vercel hoàn tất. Mở đường dẫn `https://...vercel.app` để kiểm tra.

## Phần D — Cấu hình đăng nhập Supabase
1. Sao chép URL Vercel vừa tạo.
2. Trong Supabase, vào **Authentication → URL Configuration**.
3. Đặt **Site URL** thành URL Vercel.
4. Thêm URL đó vào **Redirect URLs** và lưu.
5. Quay lại website, thử đăng ký tài khoản và xác nhận email nếu Supabase yêu cầu.

## Phần E — Kiểm tra sau khi đăng
- Mở website trên điện thoại, đăng ký và đăng nhập.
- Mở website ở hai trình duyệt/thiết bị với hai tài khoản để kiểm tra online, di chuyển và chat realtime.
- Thử đăng xuất/đăng nhập lại, tải lại trang và kiểm tra dữ liệu hồ sơ.
- Kiểm tra cả chiều dọc và chiều ngang; nếu màn hình trắng, xem **Vercel → Deployments → Build Logs** và **Supabase → Logs**.

## Lưu ý quan trọng trước khi mở công khai
LoveTown 3.0 hiện vẫn là bản prototype/MVP. Dữ liệu kinh tế, nhiệm vụ, mua hàng và thu nhập vẫn có logic chạy ở trình duyệt; người am hiểu có thể sửa dữ liệu gửi từ client. Không nên dùng xu/vật phẩm như tài sản có giá trị hoặc mở máy chủ đông người trước khi chuyển mọi thao tác thưởng, mua, nhận sự kiện và thu nhập sang Postgres RPC/Edge Functions có kiểm tra quyền, chống gọi lặp và giới hạn tần suất. Chat hiện là broadcast realtime, chưa có lịch sử lưu bền vững hay công cụ kiểm duyệt đầy đủ.
