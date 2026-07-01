# BLA Policy Companion — Advanced Flutter 2026 · `day3-stage2`

> Branch นี้คือสถานะของโปรเจกต์เมื่อ **จบวันที่ 3** — ดูภาพรวมทุก branch ที่ branch `main`

## วันที่ 3 — Advanced Routing, Security & Production Readiness

> สถานะ: **Stage 1 ✅** (Routing + Auth + Secure Storage) · **Stage 2 ✅** (SSL Pinning + Crypto + Biometric + Testing)

### Stage 1 — Routing + Reactive Auth + Secure Storage ✅
- **GoRouter** ประกาศเส้นทางแบบ declarative + **StatefulShellRoute** ทำ Bottom Navigation 5 แท็บ (แต่ละแท็บมี stack แยก)
- **Route Guard** (`redirect`) ผูกกับ Auth State ผ่าน `routerRefresh` (Listenable) — ยังไม่ล็อกอินเด้งไป `/login` อัตโนมัติ
- **Secure Storage** (`flutter_secure_storage`) เก็บ token แบบเข้ารหัสด้วย Keychain/Keystore
- **Reactive Auth** (`AuthController` แบบ `@Riverpod(keepAlive:true)`) — แหล่งความจริงเดียว: `login()` / `logout()` / กู้ session ตอนเปิดแอป
- **Login ต่อ API จริง** (POST `/auth/login` → เก็บ token → `AuthInterceptor` แนบ token จาก Secure Storage แทน demo token)
- **Logout** อยู่ในแท็บโปรไฟล์ → เคลียร์ state → ทั้งแอป redirect ไป login แบบ reactive

บัญชีทดสอบ (ล็อกอินจริงกับ API): **`customer` / `1234`**

### โครงสร้างที่เพิ่ม/เปลี่ยน (Stage 1)
```
lib/
├── core/
│   ├── router/                         # ★ ใหม่
│   │   ├── app_router.dart              # GoRouter + redirect guard + StatefulShellRoute 5 แท็บ
│   │   ├── home_shell.dart              # NavigationBar (Hugeicons) ครอบ 5 แท็บ
│   │   └── router_refresh.dart          # สะพาน auth state → Listenable ให้ router
│   ├── storage/
│   │   └── secure_storage.dart          # ★ ใหม่ — เก็บ token (Keychain/Keystore)
│   └── network/dio_client.dart          # ◇ AuthInterceptor อ่าน token จาก Secure Storage
└── features/
    ├── auth/
    │   ├── domain/auth_user.dart         # ★ AuthUser + LoginResult (freezed + JSON)
    │   ├── data/auth_repository.dart     # ★ login (POST /auth/login), getCurrentUser (GET /auth/me)
    │   └── presentation/
    │       ├── controllers/auth_controller.dart  # ★ Reactive Auth (keepAlive)
    │       └── pages/login_page.dart     # ◇ wire AuthController (คงดีไซน์เดิม)
    ├── home/.../home_page.dart           # ◇ ปุ่มลัด → context.go()
    ├── policy/.../policy_list_page.dart  # ◇ การ์ด → context.push('/policies/:id', extra)
    └── profile/.../profile_page.dart     # ◇ ปุ่มออกจากระบบ → AuthController.logout()
```
> ★ = ไฟล์ใหม่ · ◇ = ปรับ · `main.dart` เปลี่ยนเป็น `MaterialApp.router`
> **Splash คงไว้:** `/splash` เป็น route แรก (`initialLocation`) แสดงระหว่างกู้ session แล้ว redirect ไป `/home`
> หรือ `/login` ตามสถานะ auth (splash เป็น widget แสดงผลล้วน ไม่ navigate เอง)
> หมายเหตุ: `app/main_shell.dart` (เดิม) ถูกแทนที่ด้วย GoRouter/HomeShell แล้ว — เป็นไฟล์ไม่ถูกใช้ ลบทิ้งได้

### Stage 2 — Security + Native + Testing ✅
- **SSL Pinning จริง** (`core/network/ssl_pinning.dart`) — pin leaf cert ของ Render ผ่าน
  `IOHttpClientAdapter.validateCertificate` (เทียบ `base64(sha256(cert.der))`), เปิดใช้ใน dio_client
- **AES Crypto** (`core/security/crypto_service.dart` + `core/network/crypto_interceptor.dart`) —
  เข้ารหัส/ถอดรหัส payload อัตโนมัติ (ทำงานเฉพาะ payload String → เป็น no-op ปลอดภัยกับ JSON ปัจจุบัน)
- **Biometric** ผ่าน **Platform Channel** (`core/platform/device_info_service.dart` +
  `biometric_controller.dart` + Native `MainActivity.kt` / `AppDelegate.swift`) — ปุ่ม "เข้าสู่ระบบด้วย Biometric" ในหน้า login
- **Unit Testing** (`test/policy_list_controller_test.dart`, `test/auth_controller_test.dart`) —
  mocktail + ProviderContainer, override repository เป็น mock (ทดสอบเร็ว ไม่ต้องต่อเน็ต)

> ⚠️ **SSL Pinning:** ค่า pin ผูกกับ leaf cert ของ Render (หมดอายุ ~24 ส.ค. 2026) — ต่ออายุแล้วต้องอัปเดต
> pin ใหม่ใน `ssl_pinning.dart` (มีคำสั่ง openssl ให้ในไฟล์) หรือตั้ง `kEnableSslPinning = false` เพื่อปิดชั่วคราว
>
> ⚠️ **Biometric Native เป็น stub** (คืน `true`) เพื่อสาธิต Platform Channel — production ใช้ BiometricPrompt (Android) /
> LocalAuthentication (iOS) · iOS ใช้ pattern implicit-engine ใหม่ อาจต้องปรับวิธีดึง binaryMessenger

## วิธีรัน
```bash
flutter pub get                                           # deps ใหม่: crypto, encrypt, mocktail
dart run build_runner build --delete-conflicting-outputs  # สร้าง .g.dart / .freezed.dart
flutter test                                              # รัน unit tests
flutter run
```
> ต้องต่ออินเทอร์เน็ต (API บน Render + google_fonts) · ล็อกอินด้วย customer / 1234 · ต้องการ Flutter 3.27+
