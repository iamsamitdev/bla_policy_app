# BLA Policy Companion — Advanced Flutter 2026

โปรเจกต์ตัวอย่างประกอบหลักสูตร **Advanced Flutter 2026 — Scalable Architecture & Riverpod**
(แอปฝั่งลูกค้า self-service สำหรับจัดการกรมธรรม์ — ใช้ข้อมูลจำลอง ไม่เกี่ยวข้องกับลูกค้าจริง)

repo นี้แบ่งเป็น **3 branch ตามวันอบรม** โค้ดต่อเนื่องกัน แต่ละ branch คือสถานะของโปรเจกต์เมื่อจบวันนั้น
ทำให้เห็นพัฒนาการทีละวันได้ชัดเจน

## 🌿 Branch ทั้งหมด

| Branch | เนื้อหา | สถานะข้อมูล |
|--------|---------|-------------|
| `main` | ภาพรวมหลักสูตร + baseline ร่วม (README, .gitignore, analysis_options) | — |
| `day1` | Feature-first + Riverpod (Provider / Notifier / FutureProvider / Consumer) | Mock (offline) |
| `day2` | Dio + REST API + freezed/JSON + Caching + Pull-to-refresh + Pagination + Claim | ต่อ API จริง |
| `day3` | GoRouter + Route Guard + Security (Secure Storage / SSL Pinning / Crypto) + Biometric + Testing | ต่อ API จริง + security ครบ |

## 🧭 วิธีใช้

```bash
git clone <repo-url>
cd bla_policy_companion

git checkout day1      # ดูสถานะจบวันที่ 1
git checkout day2      # ดูสถานะจบวันที่ 2
git checkout day3      # ดูสถานะจบวันที่ 3 (สมบูรณ์)

git diff day1 day2     # เทียบว่าวันที่ 2 เพิ่ม/แก้อะไร
git diff day2 day3     # เทียบว่าวันที่ 3 เพิ่ม/แก้อะไร
```

## ⚙️ ความต้องการของระบบ

- Flutter SDK 3.27 ขึ้นไป (ใช้ API `Color.withValues`)
- Dart SDK 3.4 ขึ้นไป
- IDE: VS Code หรือ Android Studio + Emulator/Simulator หรือเครื่องจริง

## 🚀 วิธีรัน (ทุก branch)

```bash
flutter create .                                          # สร้าง scaffold android/ios ครั้งแรก
flutter pub get
dart run build_runner build --delete-conflicting-outputs  # สร้างไฟล์ .g.dart / .freezed.dart
flutter run
```

## 🌐 ฝั่ง API (ใช้ตั้งแต่ day2)

ตั้งแต่ `day2` แอปจะดึงข้อมูลจาก REST API จริง — โปรเจกต์ Mock API (Node.js + Express + PostgreSQL)
อยู่ในโฟลเดอร์ `bla_mock_api/` (แยกต่างหาก) ดูวิธีรัน/deploy ใน README ของโฟลเดอร์นั้น

## 🏛️ สถาปัตยกรรม (Feature-first)

```
lib/
├── main.dart
├── core/            # โครงสร้างพื้นฐานที่ใช้ร่วม (network, router, security, storage, theme) — ทยอยเพิ่มตามวัน
└── features/        # แยกตามฟีเจอร์ (policy, auth, claim, payment, ...) แต่ละฟีเจอร์มี domain/data/presentation
```

> โปรเจกต์เก็บเฉพาะ source code (ต้องรัน `flutter create .` เพื่อ generate scaffold android/ios)
