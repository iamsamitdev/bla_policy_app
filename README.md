# BLA Policy Companion — Advanced Flutter 2026

แอปฝั่งลูกค้า (self-service) สำหรับจัดการกรมธรรม์ประกันชีวิต — โปรเจกต์ประกอบหลักสูตร
**Advanced Flutter 2026: Scalable Architecture & Riverpod** (3 วัน) · ใช้ข้อมูลจำลอง ไม่เกี่ยวข้องกับลูกค้าจริง

> Branch นี้ (`day3-stage3`) คือ **สถานะสมบูรณ์ปลายทางของหลักสูตร** — รวมเนื้อหาทั้ง 3 วันเข้าด้วยกัน

---

## 🌿 โครงสร้าง Branch (ตามวันอบรม)

| Branch | เนื้อหา | สถานะข้อมูล |
|--------|---------|-------------|
| `main` | ภาพรวมหลักสูตร + baseline | — |
| `day1` | Feature-first + Riverpod + Design System (UI ครบทุกหน้า) | Mock (offline) |
| `day2` | Dio + REST API + freezed/JSON + Caching + Pull-to-refresh + Pagination + Claim | ต่อ API จริง |
| `day3-stage1` | GoRouter + Route Guard + Login จริง + Secure Storage | ต่อ API + auth จริง |
| `day3-stage2` | Security (SSL Pinning/AES) + Biometric + PIN + Testing | ต่อ API + security ครบ |
| **`day3-stage3`** | **โปรไฟล์: แก้ไขข้อมูลจริง + เปลี่ยนรหัสผ่าน + i18n ครบทุกหน้า (ไทย/EN) + Dark Mode** | ต่อ API ครบทุกฟีเจอร์ |

---

## 🧰 เทคโนโลยีที่ใช้

| ด้าน | แพ็กเกจ/เครื่องมือ |
|------|--------------------|
| State Management | `flutter_riverpod`, `riverpod_annotation` (code generation) |
| i18n / การตั้งค่า | `flutter_localizations` + `intl` (ARB/gen-l10n), `shared_preferences` (จำภาษา/ธีม) |
| Model / Serialization | `freezed`, `json_serializable` |
| Network | `dio` (+ Interceptors, SSL Pinning) |
| Routing | `go_router` (StatefulShellRoute + redirect guard) |
| Security | `flutter_secure_storage`, `crypto` (SSL pin), `encrypt` (AES) |
| Native | Platform Channel (MethodChannel) + `androidx.biometric` (BiometricPrompt) |
| UI | `google_fonts` (Inter+Anuphan), `hugeicons`, `skeletonizer` |
| Testing | `mocktail` + `ProviderContainer` |

---

## ✨ ฟีเจอร์

**Auth & ความปลอดภัย** (ไฮไลต์ Day 3)
- เข้าสู่ระบบด้วยรหัสผ่าน (ต่อ API จริง) · สมัครสมาชิก · ลืม/ตั้งรหัสผ่านใหม่ (ต่อ API จริง)
- **เข้าสู่ระบบเร็ว** หลังเคยล็อกอิน: **Biometric** (ลายนิ้วมือ/ใบหน้า จริงผ่าน BiometricPrompt) หรือ **PIN 6 หลัก**
- **ตั้งค่า PIN** (6 หลัก) + Reactive Auth (login/logout ขับเคลื่อนทั้งแอป)
- Token + credentials + PIN เก็บใน **Secure Storage** (Keychain/Keystore)
- **SSL Pinning** กัน MITM + **AES Crypto Interceptor** (application-level)

**ฟีเจอร์หลัก** (Bottom Nav 5 แท็บ)
- 🏠 หน้าแรก — สรุปวงเงิน, เบี้ยครบกำหนด, ปุ่มลัด, การแจ้งเตือน
- 🛡️ กรมธรรม์ — ค้นหา/กรองสถานะ + Skeleton Loading + Pull-to-refresh + รายละเอียด
- 📄 สินไหม — ประวัติ + ยื่นสินไหม (Mutation ผ่าน API)
- 💳 ชำระเบี้ย — บิลครบกำหนด + ประวัติแบบ Pagination (Infinite Scroll)
- 👤 โปรไฟล์ — **แก้ไขข้อมูลส่วนตัวจริง** (PUT /auth/me), **เปลี่ยนรหัสผ่าน** (POST /auth/change-password),
  ลิงก์เมนูใช้งานได้ทั้งหมด, **สลับภาษา ไทย/EN** และ **โหมดสว่าง/มืด** (จำค่าไว้ด้วย SharedPreferences), ออกจากระบบ

**ระบบธีม & ภาษา** (ไฮไลต์ Day 3 Stage 3)
- **i18n มาตรฐาน ครบทุกหน้า**: `flutter_localizations` + ARB (`lib/l10n/app_th.arb` / `app_en.arb`, ~180 คีย์)
  → `flutter gen-l10n` สร้าง `AppLocalizations` (`app_localizations.dart` + `_th` / `_en`)
  - แปล **ข้อความ UI ทั้งแอป**: Login/Register/Forgot/Reset/PIN, หน้าแรก, กรมธรรม์, สินไหม, ชำระเบี้ย,
    โปรไฟล์, แถบเมนูล่าง (nav) — สลับ ไทย/EN ได้ทั้งแอปทันที
  - **ข้อความที่มี placeholder** เช่น `totalPoliciesSubtitle({total})`, `premiumPerYear({amount})`,
    `loadFailedClaims({error})` ใช้รูปแบบ ICU ของ ARB
  - **ป้ายสถานะใน Domain** ใช้ extension แบบรับ `AppLocalizations`:
    `PolicyStatus.label(l)` / `ClaimStatus.label(l)` (แทน getter คงที่เดิม) เพื่อให้ enum แปลตามภาษาได้
  - หมายเหตุ: **ข้อมูลจาก API** (ชื่อแผนกรมธรรม์ ยอดเงิน ชื่อผู้ใช้) ยังคงตามค่าจริงจากเซิร์ฟเวอร์ ไม่ถูกแปล
- **Dark Mode ด้วย `ThemeExtension`** (`AppPalette`): เพิ่มชุดสี semantic ที่สลับตามธีม —
  โหมดสว่างให้ค่าเท่าเดิมทุกประการ, ทยอย migrate หน้าอื่นมาใช้ `context.palette` ได้
- **การตั้งค่าแบบ reactive + persisted**: `localeControllerProvider` / `themeModeControllerProvider`
  (Riverpod + SharedPreferences) · `main()` โหลด prefs ครั้งเดียวแล้ว override เข้า ProviderScope

---

## 🔐 Flow การเข้าสู่ระบบ (Day 3)

```
เปิดแอป → /splash (กู้ session)
      │
      ├── มี token ที่ยังใช้ได้ ──────────────▶ /home (เข้าแอปเลย)
      │
      └── ไม่มี token ──▶ /login
                            ├── ยังไม่เคยล็อกอิน → กรอก user/pass → login (API)
                            │        └─ สำเร็จ → เก็บ token + credentials → /home
                            └── เคยล็อกอินแล้ว (มี credentials) → "เข้าสู่ระบบเร็ว":
                                     ├─ 🔒 Biometric → BiometricPrompt → login ด้วย credentials ที่เก็บ
                                     ├─ 🔢 PIN → /pin-login → ตรวจ PIN → login ด้วย credentials
                                     └─ ↩ กลับไปใช้รหัสผ่าน
```

- **Route Guard** (`redirect`) ผูกกับ `AuthController` ผ่าน `routerRefresh` — `logout()` ครั้งเดียวเด้งกลับ `/login` ทั้งแอปแบบ reactive
- บัญชีทดสอบ (API): **`customer` / `1234`** · **PIN ทดสอบ: `123456`**

---

## 🏛️ สถาปัตยกรรม (Feature-first + Clean layers)

```
lib/
├── main.dart                       # async: โหลด prefs → ProviderScope(override) + MaterialApp.router (theme/locale)
├── l10n/                           # i18n — ARB + ไฟล์ที่ gen-l10n สร้าง
│   ├── app_th.arb, app_en.arb       # ข้อความ UI ทั้งแอป (~180 คีย์, ไทย/อังกฤษ)
│   └── app_localizations*.dart       # (generated) AppLocalizations + _th/_en
├── core/
│   ├── config/app_config.dart       # ค่า env รวมที่เดียว (baseUrl/timeout)
│   ├── icons/app_icons.dart         # ระบบไอคอน Hugeicons (wrapper + AppIconData)
│   ├── l10n/l10n_ext.dart            # context.l10n → AppLocalizations
│   ├── settings/settings_providers.dart  # sharedPreferences + LocaleController + ThemeModeController
│   ├── theme/                       # Design System tokens (colors/typography/spacing/theme + app_palette)
│   ├── widgets/                     # component กลาง reuse (AppButton, AppCard, GradientHeader, ...)
│   ├── utils/date_format.dart        # thaiDate(), money()
│   ├── network/                     # Dio + interceptors + security
│   │   ├── dio_client.dart           # ประกอบ Auth + Crypto + SSL Pinning
│   │   ├── auth_interceptor.dart     # แนบ Bearer token + ดักจับ 401
│   │   ├── crypto_interceptor.dart   # เข้ารหัส/ถอดรหัส payload (AES)
│   │   ├── ssl_pinning.dart          # Certificate Pinning (validateCertificate)
│   │   └── api_exception.dart        # mapDioError
│   ├── security/crypto_service.dart # AES-256 (encrypt/decrypt)
│   ├── storage/secure_storage.dart  # token + biometric credentials + PIN
│   ├── platform/device_info_service.dart  # Platform Channel (biometric/deviceId)
│   └── router/                      # GoRouter + guard + shell
│       ├── app_router.dart, home_shell.dart, router_refresh.dart
└── features/                        # แยกตามฟีเจอร์: domain / data / presentation
    ├── auth/     (login, register, forgot/reset, pin-setup, pin-login, splash + controllers)
    ├── home/     (dashboard)
    ├── policy/   (freezed model + Dio repo + caching controller + list/detail)
    ├── claim/    (repo + controller + claims page + ยื่นสินไหม sheet)
    ├── payment/  (repo + pagination controller + payments page)
    └── profile/  (โปรไฟล์ + แก้ไขข้อมูล + เปลี่ยนรหัสผ่าน + สลับภาษา/ธีม + logout)

android/app/src/main/kotlin/.../MainActivity.kt   # FlutterFragmentActivity + BiometricPrompt (จริง)
ios/Runner/AppDelegate.swift                       # Platform Channel (implicit-engine)
test/                                              # unit tests (auth, policy) ด้วย mocktail
```

**รูปแบบ State Management (Riverpod):** ทุกชั้นฉีดผ่าน `@riverpod` provider — Controller (Notifier)
→ Repository → Dio → API · ทดสอบง่ายด้วยการ override provider เป็น mock (ดู `test/`)

---

## ▶️ วิธีรัน

```bash
flutter pub get                                           # ดึง deps + สร้าง AppLocalizations (gen-l10n อัตโนมัติ เพราะ generate: true)
dart run build_runner build --delete-conflicting-outputs  # สร้าง .g.dart / .freezed.dart (รวม settings_providers + auth_user ที่มี phone)
flutter test                                              # รัน unit tests
flutter run
```

> ครั้งแรกหลัง pull branch นี้: ถ้า IDE ฟ้อง `AppLocalizations` ไม่พบ ให้สั่ง `flutter gen-l10n` เพิ่ม
> (ไฟล์ถูกสร้างที่ `lib/l10n/app_localizations.dart` — gitignore ไว้ เช่นเดียวกับ `.g.dart`)

**ความต้องการของระบบ**
- Flutter SDK 3.27+ · Dart 3.4+
- ต่ออินเทอร์เน็ต (API บน Render `https://bla-mock-api.onrender.com/v1` + google_fonts)
- **Android biometric:** ต้องมี `androidx.biometric` ใน `android/app/build.gradle.kts` (ใส่ไว้แล้ว),
  `MainActivity` เป็น `FlutterFragmentActivity`, และ **minSdk ≥ 23** (Android 6.0)

---

## ⚠️ หมายเหตุสำคัญ

- **SSL Pinning** ผูกกับ leaf certificate ของ Render (Google Trust Services, หมดอายุ ~24 ส.ค. 2026)
  เมื่อ cert ต่ออายุ ต้องอัปเดต pin ใน `ssl_pinning.dart` (มีคำสั่ง `openssl` ในไฟล์) หรือตั้ง
  `kEnableSslPinning = false` เพื่อปิดชั่วคราว
- **AES Crypto Interceptor** ทำงานเฉพาะ payload ที่เป็น String — API ปัจจุบันเป็น JSON (Map)
  จึงเป็น no-op ปลอดภัย (โครงไว้สาธิตแนวคิด พร้อมใช้เมื่อ backend รองรับ encrypted payload)
- **PIN/Biometric credentials** เก็บใน Secure Storage — ในเดโมเก็บรหัสผ่านไว้เพื่อ re-login;
  production ควรเก็บ **refresh token** แทนรหัสผ่าน
- ไฟล์ `.g.dart` / `.freezed.dart` เป็นโค้ดที่ build_runner สร้าง (gitignore ไว้) — clone มาใหม่ต้องรัน build_runner ก่อน

---

## 🌐 ฝั่ง API (`bla_mock_api` — แยกโปรเจกต์)

Node.js + Express + PostgreSQL (deploy บน Render) · endpoints: `auth/login`, `auth/me`,
**`PUT auth/me`** (แก้ไขโปรไฟล์), **`auth/change-password`**, `auth/register`, `auth/forgot-password`,
`auth/reset-password`, `policies` (CRUD), `claims`, `payments` — ดูรายละเอียดใน `bla_mock_api/README.md`

> ⚠️ Stage 3 เพิ่มคอลัมน์ `phone` ในตาราง users + 2 endpoint ใหม่ (`PUT /auth/me`, `POST /auth/change-password`)
> — ต้อง **redeploy API บน Render** (และ migrate/reset ฐานข้อมูลให้มีคอลัมน์ phone) จึงจะใช้ฟีเจอร์แก้ไขโปรไฟล์/เปลี่ยนรหัสผ่านได้จริง
