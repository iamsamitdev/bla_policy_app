# BLA Policy Companion — Advanced Flutter 2026

แอปฝั่งลูกค้า (self-service) สำหรับจัดการกรมธรรม์ประกันชีวิต — โปรเจกต์ประกอบหลักสูตร
**Advanced Flutter 2026: Scalable Architecture & Riverpod** (3 วัน) · ใช้ข้อมูลจำลอง ไม่เกี่ยวข้องกับลูกค้าจริง

> Branch สุดท้าย (`day3-stage4`) คือ **สถานะสมบูรณ์ปลายทางของหลักสูตร** — รวมเนื้อหาทั้ง 3 วัน + เตรียมเผยแพร่ (Release)

---

## 🌿 โครงสร้าง Branch (ตามวันอบรม)

| Branch | เนื้อหา | สถานะข้อมูล |
|--------|---------|-------------|
| `main` | ภาพรวมหลักสูตร + baseline | — |
| `day1` | Feature-first + Riverpod + Design System (UI ครบทุกหน้า) | Mock (offline) |
| `day2` | Dio + REST API + freezed/JSON + Caching + Pull-to-refresh + Pagination + Claim | ต่อ API จริง |
| `day3-stage1` | GoRouter + Route Guard + Login จริง + Secure Storage | ต่อ API + auth จริง |
| `day3-stage2` | Security (SSL Pinning/AES) + Biometric + PIN + Testing | ต่อ API + security ครบ |
| `day3-stage3` | โปรไฟล์: แก้ไขข้อมูลจริง + เปลี่ยนรหัสผ่าน + i18n ครบทุกหน้า (ไทย/EN) + Dark Mode | ต่อ API ครบทุกฟีเจอร์ |
| **`day3-stage4`** | **เตรียมเผยแพร่: ชื่อแอป "BLA PLC" + เวอร์ชัน 1.0.0 + App Icon (iOS/Android) + คู่มือ Deploy** | พร้อมขึ้น Store |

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
- **i18n มาตรฐาน**: `flutter_localizations` + ARB (`lib/l10n/app_th.arb` / `app_en.arb`) → `flutter gen-l10n`
  สร้าง `AppLocalizations` · แปลเฉพาะ **ข้อความ UI** (เนื้อหาจาก API ยังเป็นไทยตามข้อมูลจริง)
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

## 🚀 การเผยแพร่ (Deploy / Release) — Day 3 Stage 4

### สิ่งที่ตั้งค่าไว้แล้วใน branch นี้

| รายการ | ค่า | ไฟล์ที่แก้ |
|--------|-----|-----------|
| ชื่อแอป (แสดงหน้าจอ) | **BLA PLC** | `AndroidManifest.xml` (`android:label`), `ios/Runner/Info.plist` (`CFBundleDisplayName`), `main.dart` (`title`) |
| เวอร์ชัน | **1.0.0 (build 1)** | `pubspec.yaml` → `version: 1.0.0+1` |
| App Icon | `assets/images/blaplc_icon.png` | `pubspec.yaml` → บล็อก `flutter_launcher_icons` |
| ภาษาที่รองรับ | th, en | `Info.plist` → `CFBundleLocalizations` |
| สิทธิ์ Biometric | `USE_BIOMETRIC` (Android), `NSFaceIDUsageDescription` (iOS) | `AndroidManifest.xml`, `Info.plist` |

> **เรื่องเวอร์ชัน:** `version: X.Y.Z+build` ใน pubspec → `X.Y.Z` คือ versionName (แสดงผู้ใช้),
> `build` คือ versionCode (Android) / CFBundleVersion (iOS) · **ทุกครั้งที่อัปโหลดขึ้น Store ซ้ำ ต้องเพิ่มเลข build** (เช่น `1.0.0+2`)

### ขั้นที่ 0 — สร้าง App Icon (ทำครั้งเดียว ครอบคลุมทั้ง iOS + Android)

```bash
flutter pub get
dart run flutter_launcher_icons     # อ่านบล็อก flutter_launcher_icons ใน pubspec
```

จะเขียนไอคอนให้อัตโนมัติ: Android `android/app/src/main/res/mipmap-*/ic_launcher.*` (+ adaptive icon)
และ iOS `ios/Runner/Assets.xcassets/AppIcon.appiconset/*` → **commit ไฟล์ที่ถูกสร้างทั้งหมด**

> ⚠️ ภาพต้นฉบับควรเป็น **สี่เหลี่ยมจัตุรัส 1024×1024** และ (สำหรับ iOS) **ไม่มี alpha** (`remove_alpha_ios: true` จัดการให้)
> · โลโก้ปัจจุบันมีข้อความ "BLA PLC" ชิดขอบล่าง — บน Android adaptive mask (วงกลม/squircle) อาจถูกตัดบางส่วน
> ถ้าต้องการงานเนียนระดับ production ให้ทำภาพ `adaptive_icon_foreground` แยกที่วางโลโก้ ~70% กลางภาพและเว้น safe zone

---

### 🤖 Android — Build & Submit (Google Play)

**1) ตั้ง Application ID จริง** (ห้ามใช้ `com.example.*` บน Play) — `android/app/build.gradle.kts`

```kotlin
android {
    namespace = "com.blaplc.app"          // เปลี่ยนเป็นของคุณ
    defaultConfig {
        applicationId = "com.blaplc.app"  // ต้องไม่ซ้ำใครบน Play
        minSdk = 23                        // ≥ 23 (จำเป็นสำหรับ biometric)
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }
}
```

**2) สร้าง Upload Keystore** (เก็บให้ดี ห้ามหาย — ใช้เซ็นทุกเวอร์ชัน)

```bash
keytool -genkey -v -keystore bla-upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

**3) สร้าง `android/key.properties`** (อย่า commit — ใส่ใน `.gitignore`)

```properties
storePassword=<รหัส keystore>
keyPassword=<รหัส key>
keyAlias=upload
storeFile=/absolute/path/bla-upload-keystore.jks
```

**4) ผูก signing ใน `android/app/build.gradle.kts`** — บนสุดของไฟล์ + ใน `android { }`

```kotlin
import java.util.Properties
import java.io.FileInputStream

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String?
            keyPassword = keystoreProperties["keyPassword"] as String?
            storeFile = keystoreProperties["storeFile"]?.let { file(it) }
            storePassword = keystoreProperties["storePassword"] as String?
        }
    }
    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")   // เดิม debug — เปลี่ยนเป็น release
            isMinifyEnabled = true
            isShrinkResources = true
        }
    }
}
```

**5) Build**

```bash
flutter build appbundle --release   # → build/app/outputs/bundle/release/app-release.aab  (ใช้ขึ้น Play)
flutter build apk --release         # → build/app/outputs/flutter-apk/app-release.apk      (ทดสอบ/แจกตรง)
```

**6) อัปโหลด** `.aab` เข้า **Google Play Console** → สร้างแอป → เลือก track (Internal testing → Production)
→ อัปโหลด → กรอก Data safety + Content rating + Privacy Policy → ส่งรีวิว

---

### 🍎 iOS — Build & Submit (App Store / TestFlight)

> ต้องใช้ **macOS + Xcode + บัญชี Apple Developer** ( ฿ ต่อปี)

**1)** เปิดโปรเจกต์ iOS ด้วย Xcode:

```bash
open ios/Runner.xcworkspace
```

**2) Signing & Capabilities** (target Runner): เลือก **Team**, ตั้ง **Bundle Identifier** จริง
(เช่น `com.blaplc.app`), เปิด **Automatically manage signing**

**3)** ตรวจ **Version = 1.0.0 / Build = 1** (Flutter ส่งค่าจาก pubspec ให้อัตโนมัติ)

**4) Build IPA**

```bash
flutter build ipa --release          # → build/ios/ipa/*.ipa
```

**5) อัปโหลด** ผ่าน **Xcode → Organizer → Distribute App** หรือแอป **Transporter**
→ ขึ้น **App Store Connect** → แจกผ่าน **TestFlight** หรือส่ง **App Review**

---

### ✅ Checklist ก่อนส่งขึ้น Store (production)

- [ ] ลบ/ซ่อน hint บัญชีทดสอบในหน้า Login (`customer` / `1234`, `testAccountInfo`, PIN `123456`)
- [ ] เปลี่ยน `apiBaseUrl` ใน `lib/core/config/app_config.dart` เป็น backend **production** จริง (ปัจจุบันชี้ Render mock)
- [ ] **SSL Pin** ยังไม่หมดอายุ (leaf cert หมด ~24 ส.ค. 2026) — ต่ออายุแล้วอัปเดต pin ใน `ssl_pinning.dart` หรือปรับ `kEnableSslPinning` ตามนโยบาย
- [ ] `applicationId` (Android) / `Bundle Identifier` (iOS) เป็นของจริง ไม่ใช่ `com.example.*`
- [ ] เพิ่มเลข **build number** ทุกครั้งที่อัปโหลดซ้ำ
- [ ] รัน `flutter build …release` ผ่าน และทดสอบบน **เครื่องจริง** ทั้ง 2 แพลตฟอร์ม
- [ ] ไอคอน + ชื่อ "BLA PLC" แสดงถูกต้องบนเครื่องจริง (ไม่มีขอบถูกตัดผิดปกติ)
- [ ] เก็บ **Upload Keystore** (Android) ไว้ปลอดภัย — หายแล้วอัปเดตแอปเดิมไม่ได้
- [ ] เตรียม **Privacy Policy URL** + กรอกแบบฟอร์มความเป็นส่วนตัว (แอปเก็บ credential/token ใน Secure Storage, ใช้ Biometric)

---

## 🌐 ฝั่ง API (`bla_mock_api` — แยกโปรเจกต์)

Node.js + Express + PostgreSQL (deploy บน Render) · endpoints: `auth/login`, `auth/me`,
**`PUT auth/me`** (แก้ไขโปรไฟล์), **`auth/change-password`**, `auth/register`, `auth/forgot-password`,
`auth/reset-password`, `policies` (CRUD), `claims`, `payments` — ดูรายละเอียดใน `bla_mock_api/README.md`

> ⚠️ Stage 3 เพิ่มคอลัมน์ `phone` ในตาราง users + 2 endpoint ใหม่ (`PUT /auth/me`, `POST /auth/change-password`)
> — ต้อง **redeploy API บน Render** (และ migrate/reset ฐานข้อมูลให้มีคอลัมน์ phone) จึงจะใช้ฟีเจอร์แก้ไขโปรไฟล์/เปลี่ยนรหัสผ่านได้จริง
