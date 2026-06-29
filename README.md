# BLA Policy Companion — Advanced Flutter 2026 · `day1`

> Branch นี้คือสถานะของโปรเจกต์เมื่อ **จบวันที่ 1** — ดูภาพรวมทุก branch ที่ branch `main`

## วันที่ 1 — Scalable Architecture & Riverpod + Design System

วันแรกวาง **Design System** และ **UI ครบทุกหน้า** (เป็น prototype หน้าตาสมบูรณ์ตาม mockup)
ส่วน **logic จะค่อย ๆ เติมในวันถัดไป** — Day 2 ต่อ API/data จริง, Day 3 ต่อ auth/security/routing

### หน้าจอที่มี (UI)
Splash · เข้าสู่ระบบ · สมัครสมาชิก · ลืม/ตั้งรหัสผ่าน · หน้าแรก (Dashboard) ·
กรมธรรม์ (ค้นหา/กรอง) · รายละเอียดกรมธรรม์ · สินไหม · ชำระเบี้ย · โปรไฟล์ + Bottom Nav 5 แท็บ

### สิ่งที่ "ทำงานจริง" ในวันที่ 1 (Riverpod)
หน้า **รายการกรมธรรม์** จัดการ State ด้วย Riverpod เต็มรูปแบบ — `policyList` (FutureProvider),
ค้นหา (`PolicySearch`), กรองสถานะ (`PolicyStatusFilter`), และ `filteredPolicyList` (derived provider)
ดึงจาก mock repository หน้าอื่นเป็น UI ที่ใช้ข้อมูล static ไว้ก่อน

### โครงสร้าง (Feature-first + Design System)
```
lib/
├── main.dart                       # ProviderScope + MaterialApp (theme) → SplashPage
├── core/
│   ├── theme/                      # Design System tokens
│   │   ├── app_colors.dart          # palette BLA (#1855A3 ฯลฯ) + gradient
│   │   ├── app_typography.dart      # Inter + Anuphan (google_fonts)
│   │   ├── app_spacing.dart          # spacing / radius tokens
│   │   └── app_theme.dart            # ThemeData กลาง
│   └── widgets/                    # component กลางที่ reuse ทั้งแอป
│       ├── app_button.dart           # primary / secondary / social
│       ├── app_text_field.dart
│       ├── app_card.dart
│       ├── status_badge.dart
│       ├── gradient_header.dart
│       ├── info_hint.dart
│       ├── section_label.dart
│       └── app_logo.dart
└── features/
    ├── app/main_shell.dart         # Bottom Nav 5 แท็บ (IndexedStack) — Day1 nav แบบง่าย
    ├── auth/   (splash, login, register, forgot, reset)
    ├── home/   (dashboard)
    ├── policy/ (domain + data(mock) + controllers(Riverpod) + list/detail)
    ├── claim/  (claims_page — static)
    ├── payment/(payments_page — static)
    └── profile/(profile_page — static)
```

### ยังไม่มีในวันที่ 1 (จะเติม logic วันถัดไป)
- ดึงข้อมูลจาก REST API ผ่าน Dio + freezed/JSON (วันที่ 2)
- Caching, Pull-to-refresh, Skeleton, Pagination, ยื่นสินไหมจริง (วันที่ 2)
- GoRouter + Route Guard, Auth/Secure Storage, Biometric, Testing (วันที่ 3)

## วิธีรัน
```bash
flutter create .                                          # สร้าง scaffold android/ios ครั้งแรก
flutter pub get
dart run build_runner build --delete-conflicting-outputs  # สร้าง .g.dart
flutter run
```
> ใช้ google_fonts (ดึงฟอนต์ Inter/Anuphan ครั้งแรกต้องต่อเน็ต) · ต้องการ Flutter 3.27+
