# ∞Sideload (InfinitySideload) — `v0.1.0-b1110`

> **Kho phát hành công khai** (mã nguồn ứng dụng và bộ cài lưu trong kho riêng tư). Kho này phân phối các gói đã biên dịch chính thức, bộ cài USB (Windows / macOS / Linux), bộ cài từ xa (**a-Shell mini** & **Open Minis**), cấu hình `Loopback.conf`, thông tin cập nhật OTA (`app-updates.json`) và trang tạo phím tắt màn hình chính.

![∞Sideload Hero Banner](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/assets/hero-banner.jpg)

---

## Tải bản mới nhất (`v0.1.0-b1110`)

| Gói tải về (`v0.1.0-b1110` · `Latest`) | Liên kết trực tiếp |
| :--- | :--- |
| **Cài từ xa không cần PC (`a-Shell mini` · iOS 27+)** | [Hướng dẫn `ASHELL.md`](https://github.com/hongson117/InfinitySideload-releases/blob/main/ASHELL.md) · [`install-ashell.sh`](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/install-ashell.sh) · [a-Shell mini (App Store)](https://apps.apple.com/app/id1543537943) |
| **Bộ cài USB Windows (`x64`)** | [Tải `isl-windows.zip`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-windows.zip) |
| **Bộ cài USB macOS Universal (Apple Silicon & Intel)** | [Tải `isl-macos-universal.zip`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-macos-universal.zip) |
| **Bộ cài USB Linux (`x86_64`)** | [Tải `isl-linux-x86_64.tar.gz`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-linux-x86_64.tar.gz) |
| **Cài từ xa qua Open Minis (nếu máy đã có sẵn)** | [Hướng dẫn `OPEN-MINIS.md`](https://github.com/hongson117/InfinitySideload-releases/blob/main/OPEN-MINIS.md) · [`install.sh`](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/install.sh) |
| **Ứng dụng chính (`Sideload.ipa`, đã kèm sẵn Phụ 1 & Phụ 2)** | [Tải `Sideload.ipa`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/Sideload.ipa) |
| **Bộ chạy Phụ 1 & Phụ 2 (tải lẻ nếu cần)** | [`SideloadRunner1.ipa`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/SideloadRunner1.ipa) · [`SideloadRunner2.ipa`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/SideloadRunner2.ipa) |
| **WireGuard cục bộ dự phòng (`Loopback.conf` · 0 cần VPS)** | [Tải `Loopback.conf`](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/Loopback.conf) · [WireGuard (App Store)](https://apps.apple.com/app/id1441195209) |
| **Kiểm chứng toàn vẹn & nguồn build** | [`SHA256SUMS.txt`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/SHA256SUMS.txt) · [`BUILD-SOURCE.json`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/BUILD-SOURCE.json) |

---

## Điểm nổi bật trên `v0.1.0-b1110`

1. **Quản lý Thư mục Tweak kiểu LiveContainer (`.dylib` & `.deb`):**
   - Tạo/đổi tên/xóa **Thư mục Tweak** dùng chung; nhập trực tiếp cả tệp `.dylib` rời lẫn gói **`.deb`** (tự động giải nén `data.tar.gz` / `data.tar.xz` / `data.tar`, hỗ trợ Rootful & Rootless).
   - **Bật/tắt linh hoạt từng `.dylib`** hoặc **bật/tắt toàn bộ thư mục** mà không cần xóa file; hỗ trợ gắn theo từng app hoặc bật **Toàn cục**, kèm nút **Chuẩn bị lại hàng loạt** các app có thay đổi Tweak chỉ với 1 lần xác thực.
2. **Tự phát hiện đổi/hết hạn chứng chỉ & Chuẩn bị lại tất cả 1 chạm:**
   - Tự đọc `SHA-256` chứng chỉ đang ký `∞Sideload` đối chiếu từng app trong Container (`cert_sha256` & `certificate_expires`). Khi đổi/hết hạn chứng chỉ, hiện khối **Khôi phục chứng chỉ Container → Chuẩn bị lại tất cả** ngay đầu tab Ứng dụng — chỉ xác thực **1 lần duy nhất**, ký lại toàn bộ app cục bộ với thanh tiến độ + nút **Dừng**, giữ nguyên **100% dữ liệu và đăng nhập**.
3. **Kết nối trực tiếp 0-VPN · 0-Wi-Fi (Hotspot + Classic Lockdown):** Gia hạn 7 ngày và cài ứng dụng trực tiếp bằng Wi-Fi hoặc bật Điểm truy cập cá nhân (5G/4G), **không cần bật VPN** (có WireGuard cục bộ `127.0.0.1:51820` làm đường dự phòng).
4. **Vá triệt để Apple GSA `-20970` & `-29004`:** Chuẩn hóa header Xcode / `capp`, trạng thái `ani_state_3` và tự xoay máy chủ Anisette macOS-ADI (`ani.iloader.app`, `mac-ani.jkcoxson.com`, …).
5. **Đa nhiệm 2–3 Container thật trong RAM (`★★★`):** Tự động điều phối `∞Sideload` Chính + `∞Sideload 1` + `∞Sideload 2`, nhân bản 2 Zalo / 2 Facebook ngay trong nút `⋯` từng app (tách biệt hoàn toàn Data, AppGroup, Keychain) và giữ nền phát nhạc (`Audio Pin`).
6. **Chế độ Chứng chỉ mua (`.p12` + `.mobileprovision`):** 1 nút cài IPA thống nhất hỗ trợ cài trực tiếp qua OTA cục bộ (`127.0.0.1`), đổi Icon/tên/App ID, chèn `.dylib`/`.deb` hoặc chọn thẳng từ **Thư mục Tweak**.
7. **Chống phình dung lượng & Chẩn đoán 1 chạm:** Dùng chung 1 gói `Prepared.app` cho cả 3 Container, nút **Clear Cache** giữ nguyên đăng nhập, chuyển đổi ngôn ngữ `VI` / `EN` tức thì và sao chép Crash Log 1 chạm.

---

## So sánh nhanh với SideStore + LiveContainer

![So sánh ∞Sideload vs SideStore + LiveContainer](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/assets/vs-sidestore-livecontainer.jpg)

| Hạng mục | **∞Sideload (`v0.1.0-b1110`)** | **SideStore + LiveContainer** |
| :--- | :--- | :--- |
| **Kiến trúc** | **1 ứng dụng duy nhất (All-in-One):** Ký Apple ID/`.p12`, tự gia hạn 7 ngày, kho nguồn, cài từ xa và Đa Container trong cùng 1 app. | **2 ứng dụng rời:** Cài SideStore trước rồi cài LiveContainer và xuất/đồng bộ `.p12` thủ công. |
| **Gia hạn 0-VPN / 0-Wi-Fi** | Hỗ trợ trực tiếp qua Wi-Fi hoặc Điểm truy cập cá nhân (Hotspot), có WireGuard cục bộ dự phòng. | Bắt buộc bật VPN loopback mỗi lần gia hạn. |
| **Quản lý Tweak** | Thư mục Tweak bật/tắt từng `.dylib` & cả thư mục, giải nén trực tiếp `.deb`, dùng chung cả Container lẫn `.p12`. | Hỗ trợ thư mục Tweak trong LiveContainer, không có chế độ cài `.p12` OTA tích hợp. |
| **Khi đổi/hết hạn chứng chỉ** | Tự cảnh báo từng app và có nút **Chuẩn bị lại tất cả (1 lần xác thực)**. | Phải ký lại từng ứng dụng thủ công. |

---

## Hướng dẫn cài đặt

### Nhánh 1 — Cài từ xa trực tiếp trên iPhone/iPad (0 cần PC · iOS 27+)

**Cách 1A — Qua `a-Shell mini` (Khuyên dùng, có sẵn miễn phí trên App Store):**
Tải [**a-Shell mini (`id1543537943`)**](https://apps.apple.com/app/id1543537943), bật Chế độ nhà phát triển, mở app và dán:

```sh
curl -fsSL https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/install-ashell.sh | sh
```

*(Mirror jsDelivr nếu mạng chặn GitHub Raw: `curl -fsSL https://fastly.jsdelivr.net/gh/hongson117/InfinitySideload-releases@main/install-ashell.sh | sh` — Xem hướng dẫn chi tiết tại [`ASHELL.md`](https://github.com/hongson117/InfinitySideload-releases/blob/main/ASHELL.md).)*

**Cách 1B — Qua `Open Minis` (nếu máy đã cài sẵn Open Minis 1.16+):**

```sh
wget -qO- https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/install.sh | sh
```

*(Mirror jsDelivr: `wget -qO- https://fastly.jsdelivr.net/gh/hongson117/InfinitySideload-releases@main/install.sh | sh` — Xem [`OPEN-MINIS.md`](https://github.com/hongson117/InfinitySideload-releases/blob/main/OPEN-MINIS.md).)*

### Nhánh 2 — Cài qua cáp USB (~30 giây · iOS 17.4+)
Yêu cầu: iPhone/iPad đã bật **Chế độ nhà phát triển** và bấm **Tin cậy máy tính này** khi cắm cáp dữ liệu.

- **Windows 10/11 (cần Apple Devices hoặc iTunes):** Tải [`isl-windows.zip`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-windows.zip) → giải nén → chạy **`Cai-iSideload.bat`** → bấm **`1`** (xem [`WINDOWS.md`](https://github.com/hongson117/InfinitySideload-releases/blob/main/WINDOWS.md)).
- **macOS (Apple Silicon & Intel):** Tải [`isl-macos-universal.zip`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-macos-universal.zip) → giải nén → chạy bộ cài (xem [`MACOS.md`](https://github.com/hongson117/InfinitySideload-releases/blob/main/MACOS.md)).
- **Linux (`x86_64`):** Tải [`isl-linux-x86_64.tar.gz`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-linux-x86_64.tar.gz) → giải nén → chạy script cài.

### Cập nhật OTA (cho máy đã cài `∞Sideload`)
Mở **∞Sideload → Cài đặt → Kiểm tra cập nhật → Tải, ký và cập nhật** (bật Wi-Fi hoặc Điểm truy cập cá nhân, không cần cắm cáp USB).

---

## Tác giả & Ghi công

- **Credit by HongSon (`@hongson117`)** — Thiết kế kiến trúc Đa Container (`∞Sideload` + `Phụ 1` + `Phụ 2`), đồng bộ App Group thời gian thực, kết nối 0-VPN/0-Wi-Fi, quản lý Thư mục Tweak (`.dylib`/`.deb`) và chuẩn bị hàng loạt 1 chạm.
