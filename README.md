<div align="center">

# InstagramPremium

**Tweak Instagram mã nguồn mở dành cho iOS — Biên dịch `.dylib` từ source & tiêm IPA tự động qua GitHub Actions.**

`v1.0.0` · Hỗ trợ **Instagram 457.0.0** (Decrypted IPA) · Sideload / TrollStore / Jailbreak

<p>
  <a href="https://github.com/zheedevVn/InstagramPremium/actions/workflows/buildapp.yml"><img src="https://img.shields.io/badge/Build%20IPA-GitHub%20Actions-7C3AED?style=for-the-badge&logo=githubactions&logoColor=white&labelColor=1F2430" alt="Build IPA" height="32"></a>
  <a href="https://mmovn.space"><img src="https://img.shields.io/badge/Website-mmovn.space-10B981?style=for-the-badge&logo=googlechrome&logoColor=white&labelColor=1F2430" alt="Website" height="32"></a>
  <a href="https://t.me/zheevipv1"><img src="https://img.shields.io/badge/Telegram-@zheevipv1-2AABEE?style=for-the-badge&logo=telegram&logoColor=white&labelColor=1F2430" alt="Telegram" height="32"></a>
  <a href="https://zalo.me/0944921186"><img src="https://img.shields.io/badge/Zalo-0944921186-0068FF?style=for-the-badge&labelColor=1F2430" alt="Zalo" height="32"></a>
</p>

<p>
  <a href="#-quy-trình-biên-dịch--tiêm-ipa-tự-động">Quy trình Build</a>
  ·
  <a href="#-chọn-phương-thức-cài-đặt">Cài đặt</a>
  ·
  <a href="#-hệ-sinh-thái-tính-năng">Tính năng</a>
  ·
  <a href="#-tác-giả--liên-hệ">Tác giả</a>
</p>

</div>

---

> [!NOTE]
> Dự án mã nguồn mở được phát triển và tùy biến bởi **Zhee Dev (Hồ Đức Minh)** — [`zheedevVn`](https://github.com/zheedevVn).
> Toàn bộ `.dylib` được biên dịch trực tiếp từ mã nguồn (`src/`) bằng **Theos** trên GitHub Actions, không phụ thuộc bất kỳ file nhị phân bên ngoài nào.

---

## ⚙️ Quy trình biên dịch & tiêm IPA tự động

Không cần máy Mac — GitHub Actions tự động thiết lập **Theos + iPhoneOS SDK**, biên dịch `InstagramPremium.dylib` từ mã nguồn, tải file Instagram IPA đã decrypt (mặc định `v457.0.0` từ MediaFire), và đóng gói thành file `.ipa` hoàn chỉnh.

```mermaid
flowchart LR
    A["Mã nguồn Objective-C / Logos\n(src/ + FLEXing)"] --> B["Theos + iOS 16.2 SDK\n(Biên dịch InstagramPremium.dylib)"]
    C["IPA Instagram Decrypted\n(MediaFire v457.0.0 / URL tùy chọn)"] --> D["cyan + ipapatch\n(Tiêm dylib & Patch Sideload)"]
    B --> D
    D --> E["InstagramPremium_sideloaded_v1.0.0.ipa\n(Upload GitHub Artifact)"]
```

### Các bước chạy trên GitHub Actions

1. Mở tab **Actions** trên repo [`zheedevVn/InstagramPremium`](https://github.com/zheedevVn/InstagramPremium/actions).
2. Chọn workflow **Build InstagramPremium IPA** → bấm **Run workflow**.
3. Để nguyên link MediaFire mặc định (`v457.0.0`) hoặc dán link IPA decrypted khác của bạn.
4. Chờ quá trình biên dịch & đóng gói hoàn tất rồi tải file `.ipa` ở mục **Artifacts**.

| Tham số đầu vào | Mặc định | Mô tả |
| :--- | :--- | :--- |
| `decrypted_instagram_url` | Link MediaFire `v457.0.0` | Link tải Instagram IPA đã decrypt (hỗ trợ tự động giải link MediaFire hoặc link trực tiếp) |
| `upload_artifact` | `true` | Tự động upload file `.ipa` thành phẩm lên mục Artifacts |

---

## 📲 Chọn phương thức cài đặt

```mermaid
flowchart TD
    Start["Thiết bị iOS của bạn?"] --> Check{"Cách cài đặt bạn dùng?"}
    Check -->|"Sideload (AltStore / SideStore / Feather / ESign)"| Sideload["Tải InstagramPremium_sideloaded.ipa\ntừ GitHub Actions Artifacts"]
    Check -->|"TrollStore"| TS["Cài trực tiếp file .ipa\nbằng TrollStore"]
    Check -->|"Jailbreak (Rootless / Rootful)"| JB["Biên dịch file .deb qua\n./build.sh rootless hoặc rootful"]
```

> [!TIP]
> Sau khi cài đặt và mở Instagram, **nhấn giữ (1–2 giây) nút 3 gạch (`☰`)** ở góc trên bên phải trang cá nhân hoặc **nhấn giữ tab Trang chủ (Home)** ở thanh điều hướng dưới cùng để mở **Cài đặt InstagramPremium**.

---

## 🧩 Hệ sinh thái tính năng

```mermaid
graph TD
    Core["InstagramPremium Core"] --> General["Chung & Giao diện\nChặn Ads, Ẩn Meta AI, Liquid Glass, App Icon"]
    Core --> Feed["Bảng tin (Feed)\nẨn Story Tray, Ẩn Threads, Ẩn Bài gợi ý"]
    Core --> Reels["Reels & Video\nẨn Header, Tắt cuộn Reels, Xác nhận làm mới"]
    Core --> DM["Tin nhắn & Story\nXem Story ẩn danh, Tắt đã xem DM, Lưu View-Once"]
    Core --> Media["Media & Tải xuống\nNhấn giữ tải ảnh/video/Story/Avatar HD"]
    Core --> Confirm["Xác nhận thao tác\nHỏi lại trước khi Like, Follow, Call, Comment"]
```

---

## 👨‍💻 Tác giả & Liên hệ

Dự án được phát triển và duy trì bởi **Zhee Dev (Hồ Đức Minh)**.

| Nền tảng | Thông tin liên hệ |
| :--- | :--- |
| **GitHub** | [`zheedevVn`](https://github.com/zheedevVn) |
| **Website** | [mmovn.space](https://mmovn.space) |
| **Telegram** | [t.me/zheevipv1](https://t.me/zheevipv1) |
| **Zalo** | [zalo.me/0944921186](https://zalo.me/0944921186) |
| **Facebook** | [fb.com/hoducminh.depzai](https://facebook.com/hoducminh.depzai) |
| **TikTok** | [tiktok.com/@nv1qda](https://tiktok.com/@nv1qda) |

<div align="center">

Nếu thấy dự án hữu ích, hãy nhấn ⭐ **Star** ủng hộ repo nhé!

</div>
