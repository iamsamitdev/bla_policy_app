# BLA Policy Companion — Advanced Flutter 2026 · `day2`

> Branch นี้คือสถานะของโปรเจกต์เมื่อ **จบวันที่ 2** — ดูภาพรวมทุก branch ที่ branch `main`

## วันที่ 3 — Advanced Routing, Security & Production Readiness

ต่อยอดจาก UI ของวันที่ 1 โดย **เติม logic จริง**: ถอด mock ออก แล้วเชื่อมต่อ **REST API จริง**
(deploy บน Render) ผ่าน **Dio** โดยที่ชั้น UI แทบไม่ต้องแก้ — พลังของการแยกชั้น + DI ที่วางไว้ตั้งแต่วันแรก

API: `https://bla-mock-api.onrender.com/v1` · บัญชีทดสอบฝั่ง API: `customer` / `1234`

### สิ่งที่เพิ่มในวันที่ 2
- **Dio + DI**: `core/network/dio_client.dart` (baseUrl + Interceptors), ฉีดผ่าน Riverpod provider
- **AuthInterceptor**: แนบ Bearer token ทุก request + ดักจับ 401 · **mapDioError**: แปลง error เป็นข้อความผู้ใช้
- **freezed + JSON**: อัปเกรด `Policy` เป็น immutable model + `fromJson`
- **Caching + Pull-to-refresh**: `PolicyList` เป็น AsyncNotifier (keepAlive 5 นาที + `refresh()`)
- **Skeleton Loading**: ใช้ `skeletonizer` แสดงโครงปลอมระหว่างโหลด (หน้า กรมธรรม์/สินไหม/ชำระเบี้ย)
- **ยื่นสินไหม (Mutation)**: `ClaimController` → POST `/policies/:id/claims` แล้ว invalidate รายการให้รีโหลด
- **Pagination / Infinite Scroll**: หน้าชำระเบี้ยโหลดประวัติทีละหน้า (`GET /payments?page=&limit=`)

> หมายเหตุ Day 2: ยังใช้ **demo token** (`AppConfig.demoToken`) ในการเรียก API — หน้า Login ยังไม่ผูกระบบจริง
> (เป็นเนื้อหา Day 3) · Day 3 จะสลับ AuthInterceptor ให้อ่าน token จาก Secure Storage หลังล็อกอิน

### โครงสร้างที่เพิ่ม/เปลี่ยนในวันที่ 2
```
lib/
├── core/
│   ├── config/
│   │   └── app_config.dart             # ★ ใหม่ — Env config รวมที่เดียว (baseUrl/token/timeout)
│   ├── network/                       # ★ ใหม่ — ชั้นเครือข่าย
│   │   ├── dio_client.dart             # Dio + interceptors (อ่านค่าจาก AppConfig)
│   │   ├── auth_interceptor.dart       # แนบ Bearer token + ดักจับ 401
│   │   └── api_exception.dart          # ApiException + mapDioError
│   └── utils/
│       └── date_format.dart            # ★ ใหม่ — thaiDate(), money()
└── features/
    ├── policy/
    │   ├── domain/policy.dart           # ◇ freezed + JSON (+ PolicyFake สำหรับ skeleton)
    │   ├── data/policy_repository.dart  # ◇ เรียก Dio: GET /policies, POST claims
    │   └── presentation/
    │       ├── controllers/...          # ◇ PolicyList = AsyncNotifier (cache+refresh)
    │       └── pages/policy_list_page   # ◇ + Skeleton + Pull-to-refresh
    ├── claim/                          # ★ data layer ใหม่
    │   ├── domain/claim_record.dart     # ClaimRecord + fromJson
    │   ├── data/claim_repository.dart   # GET /claims (claimListProvider)
    │   └── presentation/
    │       ├── controllers/claim_controller.dart  # ยื่นสินไหม (Mutation)
    │       ├── pages/claims_page.dart   # ◇ wire API + skeleton
    │       └── widgets/file_claim_sheet.dart      # ◇ ยื่นผ่าน API จริง
    └── payment/                        # ★ data layer ใหม่
        ├── domain/payment.dart          # Payment + fromJson
        ├── data/payment_repository.dart # GET /payments?page=&limit=
        └── presentation/
            ├── controllers/payment_history_controller.dart  # Pagination
            └── pages/payments_page.dart # ◇ Infinite Scroll
```
> ★ = ไฟล์ใหม่ · ◇ = ปรับจากวันที่ 1 · ระบบไอคอน Hugeicons (`core/icons/app_icons.dart`) คงเดิม

### ยังไม่มีในวันที่ 2 (เนื้อหาวันที่ 3)
- GoRouter + Route Guard, ระบบ Login จริง (Reactive Auth + Secure Storage)
- SSL Pinning + AES Encryption, Biometric (Platform Channel), Unit Testing

## วิธีรัน
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs  # สร้าง .g.dart / .freezed.dart
flutter run
```
> ต้องต่ออินเทอร์เน็ต (เรียก API บน Render + google_fonts) · ครั้งแรก Render free tier อาจตื่นช้า 30–60 วิ
> (ตั้ง connect/receive timeout ไว้ 25 วิ) · ต้องการ Flutter 3.27+
