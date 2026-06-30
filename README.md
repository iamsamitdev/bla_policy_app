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

### ระบบไอคอน (Hugeicons)
ทั้งแอปใช้ **Hugeicons (stroke-rounded)** ผ่าน `core/icons/app_icons.dart` ซึ่ง re-export ชื่อไอคอน
`HugeIcons.strokeRounded*` และห่อ widget `HugeIcon` ของตัวเองที่ชดเชยขนาดเชิงทัศนภาพ
(`kIconOpticalScale`) ให้สมดุลกับงานดีไซน์ — เรียกใช้ `HugeIcon(icon: ..., size: ...)`
โดยชนิดข้อมูลไอคอนคือ `AppIconData` (ใช้แทน `IconData` เดิม) แก้ที่เดียวคุมสไตล์ไอคอนทั้งระบบ

### โครงสร้างโปรเจกต์ (Feature-first + Design System)
```
bla_policy_companion/
├── lib/
│   ├── main.dart                        # ProviderScope + MaterialApp (theme) → SplashPage
│   ├── core/
│   │   ├── icons/
│   │   │   └── app_icons.dart            # ระบบไอคอน Hugeicons (wrapper HugeIcon + AppIconData)
│   │   ├── theme/                        # Design System tokens
│   │   │   ├── app_colors.dart            # palette BLA (#1855A3 ฯลฯ) + gradient
│   │   │   ├── app_typography.dart        # Inter + Anuphan (google_fonts)
│   │   │   ├── app_spacing.dart           # spacing / radius tokens
│   │   │   └── app_theme.dart             # ThemeData กลาง
│   │   └── widgets/                      # component กลางที่ reuse ทั้งแอป
│   │       ├── app_button.dart            # primary / secondary / social
│   │       ├── app_text_field.dart        # ช่องกรอก + label + toggle รหัสผ่าน
│   │       ├── app_card.dart              # การ์ดพื้นฐาน เงานุ่ม
│   │       ├── status_badge.dart          # ป้ายสถานะ (success/pending/danger/info)
│   │       ├── gradient_header.dart       # หัวหน้าจอ gradient + CircleHeaderButton
│   │       ├── info_hint.dart             # กล่องคำใบ้/หมายเหตุ
│   │       ├── section_label.dart         # หัวข้อ section
│   │       └── app_logo.dart              # โลโก้ BLA
│   └── features/                        # แยกตามฟีเจอร์ (domain / data / presentation)
│       ├── app/
│       │   └── main_shell.dart           # Bottom Nav 5 แท็บ (IndexedStack) + mainTabProvider
│       ├── auth/presentation/pages/      # splash, login, register, forgot, reset
│       ├── home/presentation/pages/      # home_page (dashboard)
│       ├── policy/
│       │   ├── domain/policy.dart         # โมเดล (plain) + enum + extension ป้ายสถานะ
│       │   ├── data/policy_repository.dart            # Mock repository (+ .g.dart)
│       │   └── presentation/
│       │       ├── controllers/policy_list_controller.dart  # Riverpod (+ .g.dart)
│       │       └── pages/                 # policy_list_page, policy_detail_page
│       ├── claim/presentation/pages/     # claims_page — static (Day 2 ต่อ API)
│       ├── payment/presentation/pages/   # payments_page — static (Day 2 ต่อ API)
│       └── profile/presentation/pages/   # profile_page — static
├── assets/images/                       # bla_icon.png, bla_logo_full.png
├── android/ ios/ web/ linux/ macos/ windows/   # scaffold (flutter create)
├── pubspec.yaml                         # deps: riverpod, google_fonts, hugeicons, freezed/json
└── analysis_options.yaml
```

> **หมายเหตุ build (Android):** โปรเจกต์อยู่ใต้พาธที่มีภาษาไทย จึงตั้ง `android.overridePathCheck=true`
> และเพิ่ม heap ใน `android/gradle.properties` · `pubspec.yaml` มี `dependency_overrides` บังคับ
> `analyzer_plugin ^0.13.0` ให้เข้ากันกับ analyzer รุ่นใหม่ (Element2 API)

### ยังไม่มีในวันที่ 1 (จะเติม logic วันถัดไป)
- ดึงข้อมูลจาก REST API ผ่าน Dio + freezed/JSON (วันที่ 2)
- Caching, Pull-to-refresh, Skeleton, Pagination, ยื่นสินไหมจริง (วันที่ 2)
- GoRouter + Route Guard, Auth/Secure Storage, Biometric, Testing (วันที่ 3)

## วิธีรัน
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs  # สร้าง .g.dart
flutter run
```
> scaffold (`flutter create .`) และ `.g.dart` ถูกสร้างไว้แล้วในโปรเจกต์นี้
> ใช้ google_fonts (ดึงฟอนต์ Inter/Anuphan ครั้งแรกต้องต่อเน็ต) · ต้องการ Flutter 3.27+
