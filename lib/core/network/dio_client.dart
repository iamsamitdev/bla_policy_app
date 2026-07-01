import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../config/app_config.dart';
import '../security/crypto_service.dart';
import '../storage/secure_storage.dart';
import 'auth_interceptor.dart';
import 'crypto_interceptor.dart';
import 'ssl_pinning.dart';

part 'dio_client.g.dart';

/// Provider ของ Dio client
///
/// ค่า config (baseUrl, timeout) อ่านจาก [AppConfig] ที่เดียว
/// Day 3: AuthInterceptor ดึง token จริงจาก Secure Storage (หลังผู้ใช้ล็อกอิน)
/// + เปิด SSL Pinning กัน MITM (Stage 2)
@riverpod
Dio dioClient(DioClientRef ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: AppConfig.connectTimeout,
      receiveTimeout: AppConfig.receiveTimeout,
      headers: {'Content-Type': 'application/json'},
    ),
  );

  final storage = ref.watch(secureStorageProvider);

  // 1) แนบ Bearer token จาก Secure Storage เข้าทุก request (อ่านสดทุกครั้ง)
  dio.interceptors.add(AuthInterceptor(() => storage.readToken()));

  // 2) เข้ารหัส/ถอดรหัส payload อัตโนมัติ (AES) — ทำงานเฉพาะ payload ที่เป็น String
  //    API ปัจจุบันเป็น JSON (Map) จึงเป็น no-op ปลอดภัย (ดูหมายเหตุใน CryptoInterceptor)
  dio.interceptors.add(CryptoInterceptor(ref.watch(cryptoServiceProvider)));

  // 3) log request/response เฉพาะใน debug mode (ปิดอัตโนมัติเมื่อ build release)
  if (kDebugMode) {
    dio.interceptors.add(LogInterceptor(responseBody: true));
  }

  // 3) เปิด SSL Pinning — ปฏิเสธการเชื่อมต่อหาก certificate ไม่ตรง pin (กัน MITM)
  applySslPinning(dio);

  return dio;
}
