# Thông số Figma — Màn Profile

Nguồn: Figma "Bài tập buổi 4", frame `Scaffold (Flutter Screen: 390px | Color: #F8FAFC)` (node `19:2`).
Đọc từ tab **Properties** của từng layer. Đơn vị: px (= logical pixel trong Flutter).

## Chung

| Thuộc tính | Giá trị |
|---|---|
| Font | **Inter** (400 / 500 / 600 / 700) |
| Line height | `100%` ở hầu hết text (= line-height "auto" của Inter ≈ 1.21 × size) |
| Icon | Material Icons (`Icons.*`) |
| Viền (stroke) | Inner alignment, tính vào layout, trừ ảnh avatar (Outer) |

### Bảng màu

| Hex | Dùng cho |
|---|---|
| `#F8FAFC` | Nền màn hình |
| `#FFFFFF` | Nền nút, thẻ |
| `#0F172A` | Chữ đậm (tiêu đề, số liệu), icon back/share |
| `#334155` | Chữ email/điện thoại, icon `alternate_email` |
| `#475569` | Đoạn About, chữ pill vị trí, icon location/email/phone |
| `#64748B` | Chữ phụ (chức danh, nhãn thống kê, subtitle dự án), icon chevron |
| `#E2E8F0` | Viền nút/pill/thẻ dự án/thẻ liên hệ, vòng avatar, divider dọc |
| `#F1F5F9` | Nền pill, ô icon, viền Stats Card, divider ngang |
| `#0284C7` | Huy hiệu verified |
| `#0F1729` | Màu shadow (opacity 4–5%) |

## Scaffold

| Thuộc tính | Giá trị |
|---|---|
| Kích thước | 390 × 1186 (Hug) |
| Layout | Vertical |
| Padding | Top 44 · Right 24 · Bottom 36 · Left 24 |
| Gap giữa các section | 24 |
| Chiều rộng nội dung | 342 |

Kiểm tra tổng: 44 + 48 + 24 + 241 + 24 + 78 + 24 + 113 + 24 + 105 + 24 + 185 + 24 + 192 + 36 = **1186**.

## 1. TopBar — `Row (MainAxisAlignment.spaceBetween)`

| Layer | Thông số |
|---|---|
| TopBar | 342 × 48 (Fixed), Horizontal, space-between |
| IconButton Back / Share | 48 × 48, radius 12, nền `#FFFFFF`, viền 1 `#E2E8F0` |
| Icon `arrow_back_ios_new` / `share` | 20 × 20, `#0F172A` |
| Text "Profile" | Inter 18 / 700, `#0F172A`, 58 × 22 |

## 2. Profile Header — `Column (CrossAxisAlignment.center)`

Column 342 × 241 (Hug), gap **8**.

| Layer | Thông số |
|---|---|
| Avatar (khối) | 140 × 140 |
| Neutral ring | Hình tròn 140 × 140, `#E2E8F0` |
| Portrait | 128 × 128 tại (6, 6), ảnh `avatar.png`, viền **3 `#FFFFFF` Outer** → vòng xám còn 3px |
| Verified badge | 32 × 32 tại (102, 102), radius 16, nền `#0284C7`, viền 3 `#FFFFFF` (Inner) |
| Icon `check` | 16 × 16, `#FFFFFF` |
| "Alex Rivers" | Inter 24 / **700** (tên layer ghi w800 nhưng thuộc tính thật là 700), `#0F172A`, 132 × 29 |
| "Lead Mobile Engineer" | Inter 15 / 500, `#64748B`, 155 × 18 |
| Location Pill | 134 × 30 (Hug), radius 20, nền `#F1F5F9`, viền 1 `#E2E8F0`, padding 6 / 14, gap 6 |
| Icon `location_on` | 14 × 14, `#475569` |
| "Tokyo, Japan" | Inter 13 / 600, `#475569`, 84 × 16 |

Kiểm tra: 140 + 8 + 29 + 8 + 18 + 8 + 30 = 241.

## 3. Stats Card — `Container > Row`

| Layer | Thông số |
|---|---|
| Card | 342 × **78 (Fixed)**, radius 20, nền `#FFFFFF`, viền 1 `#F1F5F9`, padding 18 / 20, space-between |
| Shadow | X 0, Y 8, Blur 18, Spread 0, `#0F1729` 5% |
| Column (mỗi cột) | Fill 99.33 × 43, Vertical, gap 4, căn giữa |
| Số ("148", "9 Yrs", "4.9") | Inter 20 / 700, `#0F172A`, cao 24 |
| Nhãn ("Projects", "Experience", "Rating") | Inter 12 / 500, `#64748B`, cao 15 |
| VerticalDivider | 1 × 28, `#E2E8F0` |

> Lưu ý: trong Figma, 18 + 43 + 18 = 79 > 78 nên nội dung tràn 1px (Figma không báo).
> Flutter giữ card đúng 78 và căn giữa nội dung theo chiều dọc để không bị lỗi overflow.

## 4. About Me — `Column`

| Layer | Thông số |
|---|---|
| Column | 342 × 113 (Hug), gap 8 |
| "About Me" | Inter 17 / 700, `#0F172A`, cao 21 |
| Đoạn văn | Inter 14 / 400, line-height **21**, `#475569`, 342 × 84 (4 dòng) |

Nội dung đoạn văn (nguyên văn):

> Passionate Lead Mobile Engineer specialized in Flutter, Dart, and building high-performance cross-platform applications. Focused on elegant architecture, intuitive UX, and design systems.

## 5. Skills & Expertise — `Column > Wrap`

| Layer | Thông số |
|---|---|
| Column | 342 × 105 (Hug), gap 10 |
| "Skills & Expertise" | Inter 17 / 700, `#0F172A`, cao 21 |
| Row 1 / Row 2 | gap ngang 10, cao 32 (Flutter: `Wrap(spacing: 10, runSpacing: 10)`) |
| Skill Chip | Hug × 32, radius 14, padding 8 / 14, gap 6, icon 16 × 16, chữ Inter 13 / 600 |

| Chip | Rộng | Nền | Chữ + icon | Icon |
|---|---|---|---|---|
| Flutter | 92 | `#E0F2FE` | `#0369A1` | `flutter_dash` |
| Dart | 78 | `#DCFCE7` | `#15803D` | `code` |
| Clean Arch | 120 | `#FFE4E6` | `#BE123C` | `layers` |
| UI/UX | 87 | `#F3E8FF` | `#7E22CE` | `design_services` |
| Firebase | 105 | `#FEF3C7` | `#B45309` | `local_fire_department` |

## 6. Featured Projects — `Row: 2 Expanded Cards`

| Layer | Thông số |
|---|---|
| Section | 342 × **185 (Fixed)**, gap 12; nội dung 21 + 12 + 145 = 178 → **dư 7px** phía dưới |
| "Featured Projects" | Inter 17 / 700, `#0F172A`, cao 21 |
| Row cards | 342 × 145, gap 12 |
| Card | 165 × 145, radius 16, nền `#FFFFFF`, viền 1 `#E2E8F0`, shadow X 0 · Y 4 · Blur 10 · `#0F1729` 4% |
| Ảnh | 163 × 85 (bên trong viền), cover |
| Padding nội dung | Top 8 · Right 10 · Bottom 10 · Left 10, gap 2 |
| Tiêu đề | Inter 13 / 700, `#0F172A`, cao 16 |
| Phụ đề | Inter 12 / 500, line-height 16, `#64748B` |

| Card | Ảnh | Tiêu đề | Phụ đề |
|---|---|---|---|
| 1 | `project_eshop.png` | E-Shop Flutter | Mobile App • 2026 |
| 2 | `project.png` | Crypto Vault | Finance • Clean Arch |

## 7. Contact Card — `Container > Column`

| Layer | Thông số |
|---|---|
| Card | 342 × **192 (Fixed)**, radius 20, nền `#FFFFFF`, viền 1 `#E2E8F0`, shadow X 0 · Y 4 · Blur 12 · `#0F1729` 4% |
| Row | 340 × 62 (Fixed), padding 14 / 16, space-between |
| Nhóm trái (Frame) | Horizontal, gap **14** |
| Icon Box | 34 × 34, radius 10, nền `#F1F5F9`, icon 20 × 20 |
| Chevron `chevron_right` | 20 × 20, `#64748B` |
| Divider | 340 × 1, `#F1F5F9` |

| Hàng | Icon (màu) | Chữ |
|---|---|---|
| Contact Information | `alternate_email` (`#334155`) | Inter 14 / 700, `#0F172A` |
| alex.rivers@email.com | `email` (`#475569`) | Inter 14 / 500, `#334155` |
| +81 (90) 1234-5678 | `phone` (`#475569`) | Inter 14 / 500, `#334155` |

Kiểm tra: 1 + 62 + 1 + 62 + 1 + 62 + 1 = 190 → Fixed 192 dư 2px phía dưới.

## Asset

| File | Dùng cho |
|---|---|
| `assets/images/avatar.png` | Portrait avatar |
| `assets/images/project_eshop.png` | Card E-Shop Flutter |
| `assets/images/project.png` | Card Crypto Vault |
| `assets/fonts/Inter-400/500/600/700.ttf` | Font Inter (khai báo family `Inter` trong pubspec) |

## Chỗ suy ra (không có số đo trực tiếp trong Properties)

Tài khoản xem file không có Dev Mode, nên các mục sau được suy ra từ ảnh và tổng kích thước, chứ không đọc trực tiếp:

- Cột Stats, nhóm trái của Contact Row, divider dọc: **căn giữa** theo trục phụ.
- Ảnh trong card: `BoxFit.cover`, chỉ bo 2 góc trên (do card clip theo radius 16).
- Icon dùng biến thể mặc định (filled) của Material Icons, đúng như tên layer `Icons.xxx`.
- Các layer `Statistic — folder/work/star` chỉ chứa text (Hug bằng đúng bề rộng chữ), **không có icon** dù tên gợi ý có.

## Ghi chú khi làm bằng Flutter

1. **Line height:** theme Material mặc định cho chữ `height` 1.43. Phải đặt về ~1.21 (`ThemeData(fontFamily: 'Inter', textTheme: TextTheme(bodyMedium: TextStyle(height: 1.21)))`), nếu không Stats Card sẽ bị tràn.
2. **Viền:** Figma ở đây tính stroke vào layout (ví dụ: pill Hug 134 = 132 nội dung + 2 viền), giống `Container` + `Border` của Flutter. Vì vậy padding giữ nguyên số trong Figma, không cần trừ viền.
3. **Viền avatar:** dùng `strokeAlign: BorderSide.strokeAlignOutside` cho viền trắng 3px.
4. **Shadow:** `#0F1729` 5% → `Color(0x0D0F1729)`, 4% → `Color(0x0A0F1729)`.
5. **Khung 390px:** đây là thiết kế cho điện thoại; xem trên web thì bật giả lập thiết bị rộng 390px (Chrome DevTools) để so sánh.
