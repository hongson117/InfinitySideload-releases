# ∞Sideload (InfinitySideload) — `v0.1.0-b1109`

> **Kho phát hành công khai** (mã nguồn ứng dụng và bộ cài lưu trong kho riêng tư). Kho này phân phối các gói đã biên dịch chính thức, bộ cài USB (Windows / macOS / Linux), bộ cài từ xa (Open Minis), cấu hình `Loopback.conf`, thông tin cập nhật OTA (`app-updates.json`) và trang tạo phím tắt màn hình chính.

![∞Sideload Hero Banner](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/assets/hero-banner.jpg)

---

## Tải bản mới nhất (`v0.1.0-b1109`)

| Gói tải về (`v0.1.0-b1109` · `Latest`) | Liên kết trực tiếp |
| :--- | :--- |
| **Bộ cài USB Windows (`x64`)** | [Tải `isl-windows.zip`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-windows.zip) |
| **Bộ cài USB macOS Universal (Apple Silicon & Intel)** | [Tải `isl-macos-universal.zip`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-macos-universal.zip) |
| **Bộ cài USB Linux (`x86_64`)** | [Tải `isl-linux-x86_64.tar.gz`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-linux-x86_64.tar.gz) |
| **Cài từ xa không cần PC (iPhone/iPad · Open Minis 1.16+)** | Xem lệnh cài 1 dòng ở **Nhánh 2** bên dưới · [`install.sh`](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/install.sh) |
| **Ứng dụng chính (`Sideload.ipa`, đã kèm sẵn Phụ 1 & Phụ 2)** | [Tải `Sideload.ipa`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/Sideload.ipa) |
| **Bộ chạy Phụ 1 & Phụ 2 (tải lẻ nếu cần)** | [`SideloadRunner1.ipa`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/SideloadRunner1.ipa) · [`SideloadRunner2.ipa`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/SideloadRunner2.ipa) |
| **WireGuard cục bộ dự phòng (`Loopback.conf` · 0 cần VPS)** | [Tải `Loopback.conf`](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/Loopback.conf) · [WireGuard (App Store)](https://apps.apple.com/app/id1441195209) |
| **Kiểm chứng toàn vẹn & nguồn build** | [`SHA256SUMS.txt`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/SHA256SUMS.txt) · [`BUILD-SOURCE.json`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/BUILD-SOURCE.json) |

---

## Điểm nổi bật trên `v0.1.0-b1109`

1. **Kết nối trực tiếp 0-VPN · 0-Wi-Fi (Hotspot + Classic Lockdown):** Gia hạn 7 ngày và cài ứng dụng trực tiếp bằng Wi-Fi hoặc bật Điểm truy cập cá nhân (5G/4G), **không cần bật VPN**. Vẫn tích hợp sẵn bộ phản xạ WireGuard cục bộ `127.0.0.1:51820` (`Loopback.conf`, 0 cần VPS) làm đường dự phòng.
2. **Vá triệt để Apple GSA `-20970` & `-29004`:** Chuẩn hóa header Xcode / `capp`, nâng trạng thái `ani_state_3` và tự xoay máy chủ Anisette macOS-ADI (`ani.iloader.app`, `mac-ani.jkcoxson.com`, …) khi gặp `-29004`.
3. **Tự phát hiện đổi/hết hạn chứng chỉ & Chuẩn bị lại tất cả 1 chạm:**
   - Tự đọc `SHA-256` chứng chỉ đang ký `∞Sideload` (từ Mach-O `LC_CODE_SIGNATURE` + `embedded.mobileprovision`) đối chiếu từng app trong Container (`cert_sha256` & `certificate_expires`).
   - Khi đổi/thu hồi/hết hạn chứng chỉ hoặc gặp lỗi khởi chạy, hiện khối **Khôi phục chứng chỉ Container → Chuẩn bị lại tất cả** ngay đầu tab **Ứng dụng**.
   - Chỉ xác thực chứng chỉ **1 lần duy nhất**, ký cục bộ toàn bộ ứng dụng trong Container với thanh tiến độ trực tiếp + nút **Dừng**, giữ nguyên **100% dữ liệu, tài khoản đăng nhập, Chế độ sạch và tweak `.dylib`**.
4. **Đa nhiệm 2–3 Container thật trong RAM (`★★★`):** Tự động điều phối `∞Sideload` Chính + `∞Sideload 1` + `∞Sideload 2`, nhân bản 2 Zalo / 2 Facebook chạy song song (tách biệt hoàn toàn Data, AppGroup, Keychain) và giữ nền phát nhạc (`Audio Pin`).
5. **Chế độ Chứng chỉ mua (`.p12` + `.mobileprovision`):** Cài OTA cục bộ trực tiếp (`127.0.0.1`) không cần VPN hay file ghép đôi, hỗ trợ tiêm tweak `.dylib`.
6. **Chống phình dung lượng & Chẩn đoán 1 chạm:** Dùng chung 1 gói `Prepared.app` cho cả 3 Container (tiết kiệm 75–80% bộ nhớ), nút **Clear Cache** giữ nguyên dữ liệu đăng nhập, chuyển đổi ngôn ngữ `VI` / `EN` tức thì và sao chép Crash Log 1 chạm.

---

## So sánh nhanh với SideStore + LiveContainer

![So sánh ∞Sideload vs SideStore + LiveContainer](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/assets/vs-sidestore-livecontainer.jpg)

| Hạng mục | **∞Sideload (`v0.1.0-b1109`)** | **SideStore + LiveContainer** |
| :--- | :--- | :--- |
| **Kiến trúc** | **1 ứng dụng duy nhất (All-in-One):** Ký Apple ID/`.p12`, tự gia hạn 7 ngày, kho nguồn, cài từ xa và Đa Container trong cùng 1 app. | **2 ứng dụng rời:** Cài SideStore trước rồi cài LiveContainer và xuất/đồng bộ `.p12` thủ công. |
| **Gia hạn 0-VPN / 0-Wi-Fi** | Hỗ trợ trực tiếp qua Wi-Fi hoặc Điểm truy cập cá nhân (Hotspot), có WireGuard cục bộ dự phòng. | Bắt buộc bật VPN loopback mỗi lần gia hạn. |
| **Đa nhiệm 3 Container (`★★★`)** | Tự động tận dụng đủ 3 slot Apple ID miễn phí (`Chính` + `Phụ 1` + `Phụ 2`), tự giữ nền phát nhạc (`Audio Pin`). | SideStore chiếm cố định 1 slot; phải nhân bản `LiveContainer 2` thủ công. |
| **Khi đổi/hết hạn chứng chỉ** | Tự cảnh báo từng app và có nút **Chuẩn bị lại tất cả (1 lần xác thực)**. | Phải ký lại từng ứng dụng thủ công. |

---

## Hướng dẫn cài đặt

### Nhánh 1 — Cài qua cáp USB (Khuyên dùng, ~30 giây)
Yêu cầu: iPhone/iPad đã bật **Chế độ nhà phát triển (Developer Mode)** và bấm **Tin cậy máy tính này** khi cắm cáp dữ liệu.

- **Windows 10/11 (cần cài Apple Devices hoặc iTunes):**
  1. Tải [`isl-windows.zip`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-windows.zip) và giải nén toàn bộ thư mục.
  2. Chạy **`Cai-iSideload.bat`** → bấm phím **`1`** → nhập Apple ID miễn phí (tắt bộ gõ tiếng Việt/Caps Lock khi nhập mật khẩu) và mã 2FA 6 số.
  3. Mở **Cài đặt → Cài đặt chung → Quản lý VPN & Thiết bị** trên iPhone để **Tin cậy** chứng chỉ vừa cài.
  *(Xem chi tiết tại [`WINDOWS.md`](https://github.com/hongson117/InfinitySideload-releases/blob/main/WINDOWS.md).)*
- **macOS (Apple Silicon & Intel):** Tải [`isl-macos-universal.zip`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-macos-universal.zip), giải nén và chạy bộ cài (xem [`MACOS.md`](https://github.com/hongson117/InfinitySideload-releases/blob/main/MACOS.md)).
- **Linux (`x86_64`):** Tải [`isl-linux-x86_64.tar.gz`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-linux-x86_64.tar.gz), giải nén và chạy script cài.

### Nhánh 2 — Cài từ xa trực tiếp trên iPhone/iPad (0 cần máy tính)
![Cài từ xa qua Open Minis](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/assets/open-minis-install.jpg)

Mở Terminal của **Open Minis (1.16+)** trên iPhone/iPad (iOS 27+) và dán 1 dòng lệnh:

```sh
wget -qO- https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/install.sh | sh
```

Dự phòng qua CDN jsDelivr (nếu mạng chặn `raw.githubusercontent.com`):

```sh
wget -qO- https://fastly.jsdelivr.net/gh/hongson117/InfinitySideload-releases@main/install.sh | sh
```

*(Script tự động tải và kiểm chứng `SHA-256` cho `isl-boot-aarch64` của đúng bản `v0.1.0-b1109`. Xem thêm [`OPEN-MINIS.md`](https://github.com/hongson117/InfinitySideload-releases/blob/main/OPEN-MINIS.md).)*

### Cập nhật OTA (cho máy đã cài `∞Sideload`)
Mở **∞Sideload → Cài đặt → Kiểm tra cập nhật → Tải, ký và cập nhật** (bật Wi-Fi hoặc Điểm truy cập cá nhân, không cần cắm cáp USB).

---

## Tác giả & Ghi công

- **Credit by HongSon (`@hongson117`)** — Thiết kế kiến trúc Đa Container (`∞Sideload` + `Phụ 1` + `Phụ 2`), đồng bộ App Group thời gian thực, kết nối 0-VPN/0-Wi-Fi, tự gia hạn 7 ngày và chuẩn bị hàng loạt 1 chạm.
