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
| **`day3-stage2`** | **Security (SSL Pinning/AES) + Biometric + PIN + Testing** | ต่อ API + security ครบ |

---

## 🧰 เทคโนโลยีที่ใช้

| ด้าน | แพ็กเกจ/เครื่องมือ |
|------|--------------------|
| State Management | `flutter_riverpod`, `riverpod_annotation` (code generation) |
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
- 👤 โปรไฟล์ — ข้อมูลผู้ใช้ + ตั้งค่า + ออกจากระบบ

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
├── main.dart                       # ProviderScope + MaterialApp.router
├── core/
│   ├── config/app_config.dart       # ค่า env รวมที่เดียว (baseUrl/timeout)
│   ├── icons/app_icons.dart         # ระบบไอคอน Hugeicons (wrapper + AppIconData)
│   ├── theme/                       # Design System tokens (colors/typography/spacing/theme)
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
    └── profile/  (โปรไฟล์ + logout)

android/app/src/main/kotlin/.../MainActivity.kt   # FlutterFragmentActivity + BiometricPrompt (จริง)
ios/Runner/AppDelegate.swift                       # Platform Channel (implicit-engine)
test/                                              # unit tests (auth, policy) ด้วย mocktail
```

**รูปแบบ State Management (Riverpod):** ทุกชั้นฉีดผ่าน `@riverpod` provider — Controller (Notifier)
→ Repository → Dio → API · ทดสอบง่ายด้วยการ override provider เป็น mock (ดู `test/`)

---

## ▶️ วิธีรัน

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs  # สร้าง .g.dart / .freezed.dart
flutter test                                              # รัน unit tests
flutter run
```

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
`auth/register`, `auth/forgot-password`, `auth/reset-password`, `policies` (CRUD), `claims`, `payments`
— ดูรายละเอียดใน `bla_mock_api/README.md`
