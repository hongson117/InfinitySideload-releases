# 📱 Cài `∞Sideload` Không Cần Máy Tính Qua `a-Shell` / `a-Shell mini` (`iOS 27+`)

> Dùng cho **iPhone / iPad chạy `iOS / iPadOS 27.0+`** (thay thế cho **Open Minis** đã bị Apple gỡ khỏi App Store).  
> Nếu bạn dùng **iOS 17.4 – 26.x** hoặc có sẵn máy tính, hãy dùng bộ cài USB 1 lần cho **Windows / macOS / Linux** tại [`README.md`](README.md).

---

## 1. Chuẩn bị ứng dụng chính chủ trên App Store (Miễn phí)

1. [**a-Shell mini (`id1543537943`)**](https://apps.apple.com/app/id1543537943) *(hoặc [a-Shell bản đầy đủ `id1473805438`](https://apps.apple.com/app/id1473805438))*
2. *(Tùy chọn dự phòng)* [**WireGuard (`id1441195209`)**](https://apps.apple.com/app/id1441195209) — `∞Sideload` đã hỗ trợ gia hạn **0-VPN** qua Wi-Fi / Điểm truy cập cá nhân, nhưng nên cài sẵn WireGuard làm đường dự phòng.

Bật **Wi-Fi** và bật **Chế độ nhà phát triển**:  
*Cài đặt → Quyền riêng tư & Bảo mật → Chế độ nhà phát triển → Bật*.

---

## 2. Chạy 1 lệnh cài đặt trong `a-Shell mini`

Mở **a-Shell mini**, dán nguyên dòng lệnh dưới đây rồi bấm **Enter**:

```sh
curl -fsSL https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/install-ashell.sh | sh
```

*(Nếu mạng chặn `raw.githubusercontent.com`, dùng link mirror jsDelivr:)*

```sh
curl -fsSL https://fastly.jsdelivr.net/gh/hongson117/InfinitySideload-releases@main/install-ashell.sh | sh
```

Trình hỗ trợ **`siboot`** (đã hỗ trợ chuẩn Apple GSA mới nhất) sẽ mở ra trực tiếp trên máy:
1. Ghép nối cục bộ theo hướng dẫn trên màn hình (*Cài đặt → Quyền riêng tư & Bảo mật → Chế độ nhà phát triển → Pair...*).
2. Chọn **Install → Any IPA / Link**, rồi dán link tải trực tiếp `Sideload.ipa` bản mới nhất:
   ```text
   https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/Sideload.ipa
   ```
3. Ký bằng Apple ID cá nhân và cài `∞Sideload` ra Màn hình chính.
4. Vào **Cài đặt → Cài đặt chung → Quản lý VPN & Thiết bị** để **Tin cậy** chứng chỉ Apple ID của bạn.

---

## 3. Hoàn tất thiết lập trên `∞Sideload` (0-VPN / WireGuard dự phòng)

1. Mở **`∞Sideload`** → tab **Tài khoản** → đăng nhập đúng Apple ID vừa dùng để ký ở Bước 2.
2. Nếu app chưa có file ghép đôi (`pairing.plist`), bấm **Ghép nối / Thiết lập trực tiếp** (hoặc nhập file ghép đôi từ `siboot`).
3. **Cách gia hạn 7 ngày & tự cài `Phụ 1` / `Phụ 2`:**
   - **Không cần VPN (khuyên dùng):** Chỉ cần có Wi-Fi hoặc bật **Điểm truy cập cá nhân (5G/4G)** rồi bấm **Gia hạn** / cài app bình thường.
   - **Dự phòng bằng WireGuard (0 cần VPS):** Trong `∞Sideload → Cài đặt`, bấm **Xuất `Loopback.conf` vào WireGuard** (hoặc tải [`Loopback.conf`](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/Loopback.conf)), bật tunnel **`Loopback`** rồi quay lại `∞Sideload`.

---

## Xử lý nhanh nếu gặp sự cố
- **Apple báo lỗi `-28248` (không gửi được mã SMS):** Trong `siboot`, chọn nhận mã 2FA qua **Thiết bị tin cậy (Trusted Device)** thay vì SMS, hoặc thêm/xác nhận lại số điện thoại tin cậy tại [account.apple.com](https://account.apple.com).
- **Apple báo `-20209` (tài khoản tạm khóa bảo mật):** Mở [iforgot.apple.com](https://iforgot.apple.com) để xác minh mở khóa rồi đăng nhập lại.
- **Báo đầy 2 chứng chỉ (`7460`):** Thu hồi chứng chỉ cũ không dùng nữa trên màn hình nhắc rồi ký tiếp.
