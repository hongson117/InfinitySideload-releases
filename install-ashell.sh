#!/bin/sh
# Cài đặt ∞Sideload (InfinitySideload) không cần máy tính trên iOS / iPadOS 27+
# qua a-Shell / a-Shell mini (App Store id1543537943).
# Hỗ trợ gia hạn trực tiếp 0-VPN (Wi-Fi / Điểm truy cập cá nhân) và WireGuard dự phòng.
#
# Cách chạy trong a-Shell mini:
#   curl -fsSL https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/install-ashell.sh | sh
#
# Dự phòng qua CDN jsDelivr (nếu mạng chặn raw.githubusercontent.com):
#   curl -fsSL https://fastly.jsdelivr.net/gh/hongson117/InfinitySideload-releases@main/install-ashell.sh | sh

IPA_URL="https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/Sideload.ipa"
LOOPBACK_URL="https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/Loopback.conf"

echo "====================================================================="
echo "  ∞Sideload — Cài đặt từ xa không cần PC qua a-Shell / a-Shell mini"
echo "====================================================================="
echo "Link Sideload.ipa  : $IPA_URL"
echo "Link Loopback.conf : $LOOPBACK_URL"
echo ""
echo "Khi siboot mở lên:"
echo "  1. Ghép nối cục bộ theo hướng dẫn (Settings -> Developer Mode -> Pair)"
echo "  2. Chọn: Install -> Any IPA / Link -> dán link Sideload.ipa ở trên"
echo "  3. Ký bằng Apple ID cá nhân -> Tin cậy chứng chỉ trong Cài đặt iOS"
echo "  4. Mở ∞Sideload: dùng 0-VPN (Wi-Fi/Hotspot) hoặc WireGuard (Loopback.conf)"
echo ""

if ! curl -fsSL --connect-timeout 15 https://raw.githubusercontent.com/FrizzleM/siboot/main/ashell/install.sh | sh; then
  echo "Không tải được từ GitHub Raw, đang thử mirror jsDelivr..."
  curl -fsSL --connect-timeout 20 https://fastly.jsdelivr.net/gh/FrizzleM/siboot@main/ashell/install.sh | sh
fi
