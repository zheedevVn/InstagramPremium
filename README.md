<div align="center">

# InstagramPremium

**Tweak Instagram toàn diện dành cho người dùng iOS — Build IPA tự động qua GitHub Actions.**

`v1.6.0` · Hỗ trợ **Instagram 457.0.0** (Decrypted IPA) · Tương thích Sideload / TrollStore / Jailbreak

<p>
  <a href="https://github.com/zheedevVn/InstagramPremium/actions/workflows/buildapp-from-release.yml"><img src="https://img.shields.io/badge/Build%20IPA-GitHub%20Actions-7C3AED?style=for-the-badge&logo=githubactions&logoColor=white&labelColor=1F2430" alt="Build IPA" height="32"></a>
  <a href="https://mmovn.space"><img src="https://img.shields.io/badge/Website-mmovn.space-10B981?style=for-the-badge&logo=googlechrome&logoColor=white&labelColor=1F2430" alt="Website" height="32"></a>
  <a href="https://t.me/zheevipv1"><img src="https://img.shields.io/badge/Telegram-@zheevipv1-2AABEE?style=for-the-badge&logo=telegram&logoColor=white&labelColor=1F2430" alt="Telegram" height="32"></a>
  <a href="https://zalo.me/0944921186"><img src="https://img.shields.io/badge/Zalo-0944921186-0068FF?style=for-the-badge&labelColor=1F2430" alt="Zalo" height="32"></a>
</p>

<p>
  <a href="#-quy-trình-tiêm-ipa-tự-động">Quy trình Build IPA</a>
  ·
  <a href="#-chọn-phương-thức-cài-đặt">Cài đặt</a>
  ·
  <a href="#-hệ-sinh-thái-tính-năng">Tính năng</a>
  ·
  <a href="#-đóng-góp-bản-dịch">Bản dịch</a>
  ·
  <a href="#-tác-giả--liên-hệ">Tác giả</a>
</p>

</div>

---

> [!NOTE]
> Dự án được duy trì và phát triển bởi **Zhee Dev (Hồ Đức Minh)** — [`zheedevVn`](https://github.com/zheedevVn).
> Mặc định workflow đã cấu hình sẵn IPA Instagram `v457.0.0` (MediaFire) để bạn chỉ cần bấm **Run workflow** là có ngay file `.ipa` hoàn chỉnh!

---

## ⚙️ Quy trình tiêm IPA tự động

Không cần máy Mac — GitHub Actions tự động tải file Instagram IPA đã decrypt (mặc định `com.burbn.instagram_v457.0.0`), trích xuất tweak `.dylib` + `.bundle`, nhúng Safari Extension và đóng gói thành file `.ipa` sẵn sàng cài đặt.

```mermaid
flowchart LR
    A["IPA Instagram Decrypted\n(MediaFire v457.0.0 / URL tùy chọn)"] --> C["Chuẩn bị & Kiểm tra\nInfo.plist / Version"]
    B["Tweak Assets\n(.dylib + .bundle)"] --> C
    C --> D{"Chọn chế độ Build"}
    D -->|"Sideload (Có Plugins)"| E["cyan + Safari Extension\n+ ipapatch (zxPluginsInject)"]
    D -->|"No-Plugins (Free Apple ID)"| F["cyan + NoPluginsPatch\n(Gỡ bỏ toàn bộ .appex)"]
    E --> G["InstagramPremium_sideload.ipa\n(Upload GitHub Artifact)"]
    F --> H["InstagramPremium_noplugins.ipa\n(Upload GitHub Artifact)"]
```

### Các bước chạy trên GitHub Actions

1. Mở tab **Actions** trên repo [`zheedevVn/InstagramPremium`](https://github.com/zheedevVn/InstagramPremium/actions).
2. Chọn workflow **Build InstagramPremium IPA from Release Assets** → bấm **Run workflow**.
3. Để nguyên link MediaFire mặc định (`v457.0.0`) hoặc dán link IPA decrypted khác của bạn.
4. Chọn tùy chọn phù hợp (`build_sideload` hoặc `build_noplugins`), chờ vài phút rồi tải `.ipa` ở mục **Artifacts**.

| Tham số đầu vào | Mặc định | Mô tả |
| :--- | :--- | :--- |
| `decrypted_instagram_url` | Link MediaFire `v457.0.0` | Link tải Instagram IPA đã decrypt (hỗ trợ tự động giải link MediaFire hoặc link trực tiếp) |
| `target` | `latest` | Phiên bản đích (`latest` hoặc `410` cho iOS cũ) |
| `build_sideload` | `true` | Build bản đầy đủ kèm Safari Extension & Plugins |
| `build_noplugins` | `false` | Build bản không plugins (dành cho tài khoản Apple miễn phí / đổi Bundle ID) |
| `dup_bundle_id` | *(trống)* | Đổi Bundle ID để cài song song 2 app Instagram (chỉ dùng với `build_noplugins`) |
| `dup_name` | *(trống)* | Đổi tên hiển thị ứng dụng trên màn hình chính |

---

## 📲 Chọn phương thức cài đặt

```mermaid
flowchart TD
    Start["Thiết bị iOS của bạn?"] --> Check{"Đã Jailbreak hoặc\ncó TrollStore?"}
    Check -->|"Đã Jailbreak (Rootless/Rootful)"| JB["Cài trực tiếp file .deb\nqua Sileo hoặc Zebra"]
    Check -->|"Có TrollStore"| TS["Tải IPA Sideload hoặc\ninject qua TrollFools"]
    Check -->|"iOS thường (Chưa JB)"| Cert{"Loại chứng chỉ ký IPA?"}
    Cert -->|"Chứng chỉ trả phí / Developer"| Paid["Chọn bản Sideload\n(Đầy đủ Plugins + Safari Ext)"]
    Cert -->|"Tài khoản Apple ID miễn phí\n(AltStore / SideStore)"| Free["Chọn bản No-Plugins\n(Bỏ appex để ký thành công)"]
```

> [!TIP]
> Sau khi cài đặt và mở Instagram, **nhấn giữ nút 3 gạch** ở góc trên bên phải trang cá nhân hoặc **nhấn giữ tab Home** ở thanh điều hướng dưới cùng để mở **Cài đặt InstagramPremium**.

---

## 🧩 Hệ sinh thái tính năng

```mermaid
graph TD
    Core["InstagramPremium Core"] --> UI["Giao diện & Theme\nOLED, Đổi màu Tab, Font chữ, Icon"]
    Core --> Feed["Bảng tin & Bộ lọc\nChặn Ads/AI, Grid Feed, Lọc tương tác"]
    Core --> Reels["Reels & Video\nTải HD/Audio, Tua/Tốc độ, Giới hạn thời gian"]
    Core --> DM["Tin nhắn & Story\nChống thu hồi, Xem ẩn danh, Lưu View-Once"]
    Core --> Analyzer["Phân tích & Theo dõi\nQuét Follow, Watchlist, Lịch sử thay đổi"]
    Core --> Privacy["Bảo mật & Tối ưu\nKhóa FaceID, Mã hóa dữ liệu, Xóa Cache"]
```

<details>
<summary><b>📋 Xem danh sách chi tiết toàn bộ tính năng (Nhấn để mở rộng)</b></summary>

### 🔹 Chung (General)
- Ẩn quảng cáo, Meta AI, bài viết/reels/story gắn nhãn AI.
- Lọc nội dung theo từ khóa hoặc tài khoản cho từng khu vực.
- Thêm nhiều tài khoản hơn giới hạn mặc định của Instagram.
- Chế độ luôn tắt tiếng (Always mute) cho đến khi bấm loa hoặc tăng âm lượng.
- Sao chép caption, bình luận, tiểu sử; tải/sao chép ảnh và GIF trong bình luận.
- Làm sạch link chia sẻ (xóa tham số theo dõi tracking), mở link bằng trình duyệt ngoài.
- Hỗ trợ tính năng Instagram Plus, ẩn gợi ý nâng cấp, Safari Extension mở link Instagram trực tiếp trong app.

### 🔹 Bảng tin (Feed)
- **Grid Feed**: hiển thị bảng tin dạng lưới thumbnail kèm thống kê, tùy chỉnh số cột, bo góc, định dạng ngày.
- Ẩn thanh Story, Story gợi ý, Highlight, Livestream, bài viết/tài khoản gợi ý, Threads và thẻ Facebook.
- Lọc bài viết theo số lượt thích, bình luận, lượt xem hoặc đăng lại tối thiểu/tối đa.
- Tắt tự động phát video, tắt làm mới nền, xác nhận khi kéo để làm mới.

### 🔹 Reels & Video
- Tùy chỉnh thao tác chạm/giữ để tạm dừng, mở menu phát lại (tốc độ, tua, PiP, âm thanh).
- Tự động cuộn (Auto-scroll) bỏ qua quảng cáo và reels ảnh.
- Tải toàn bộ tập của một Series trên trang cá nhân; mở rộng khung hình không bị cắt viền.
- **Reels Limit**: giới hạn số lượng hoặc thời gian xem Reels theo phiên/ngày kèm chế độ Strict Mode.

### 🔹 Tin nhắn & Story (Stories & Messages)
- Lưu giữ tin nhắn đã thu hồi (cả của bạn và đối phương) và tin nhắn tự hủy (Disappearing / View-Once).
- Chụp màn hình tin nhắn tự hủy, tự động lưu ảnh/video từ người được chọn vào thư viện riêng.
- Xem Story và Livestream ẩn danh; đánh dấu đã xem thủ công hoặc tự động.
- Ghi âm cuộc gọi thoại/video trong DM; tùy chỉnh nền chat bằng ảnh, video hoặc GIF.
- Mở khóa phông chữ tùy chỉnh, đăng video dài lên Story liền mạch không bị cắt đoạn.

### 🔹 Phân tích hồ sơ & Lưu trữ (Analyzer, Saving & Gallery)
- Quét người theo dõi / đang theo dõi, phát hiện hủy follow, lịch sử đổi tên/avatar/bio.
- **Watchlist**: tự động theo dõi tài khoản theo lịch và lưu story/post/reel/note mới.
- Tải ảnh/video HD lên tới 1080p+, tùy chọn tải riêng Audio hoặc ảnh gốc, kiểm tra trùng lặp.
- **Gallery riêng tư**: thư viện nội bộ phân loại theo người/thư mục, khóa từng thư mục bằng mật mã/FaceID, hỗ trợ chỉnh sửa và đăng lại.

### 🔹 Giao diện, Bảo mật & Tối ưu
- Theme Sáng / Tối / **OLED**, đổi màu từng tab, đổi nền trang cá nhân, cài đặt font chữ và emoji tùy chỉnh.
- Che giấu định danh thiết bị, khóa FaceID/mật mã cho từng đoạn chat, thư viện, lịch sử thông báo.
- Toàn bộ dữ liệu của tweak được mã hóa trên thiết bị, hỗ trợ sao lưu/khôi phục dạng JSON hoặc bundle nén.
- Trình duyệt MobileConfig (feature flags) nội bộ của Instagram và quản lý/dọn dẹp cache tự động.

</details>

---

## 🌐 Đóng góp bản dịch

Bạn muốn bổ sung hoặc chỉnh sửa bản dịch cho **InstagramPremium**? Quy trình đóng góp rất đơn giản:

```mermaid
flowchart LR
    A["Mở Settings -> Debug\n-> Localization trong app"] --> B["Xuất file chuỗi\nLocalizable.strings"]
    B --> C["Dịch phần giá trị bên phải\n(Giữ nguyên %@, %lu)"]
    C --> D["Đặt file vào\nsrc/Localization/Resources/code.lproj/"]
    D --> E["Tạo Pull Request lên\nzheedevVn/InstagramPremium"]
```

---

## 👨‍💻 Tác giả & Liên hệ

Dự án được phát triển, tùy biến và duy trì bởi **Zhee Dev (Hồ Đức Minh)**.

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
