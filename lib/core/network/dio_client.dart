import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../config/app_config.dart';
import '../storage/secure_storage.dart';
import 'auth_interceptor.dart';

part 'dio_client.g.dart';

/// Provider ของ Dio client
///
/// ค่า config (baseUrl, timeout) อ่านจาก [AppConfig] ที่เดียว
/// Day 3: AuthInterceptor ดึง token จริงจาก Secure Storage (หลังผู้ใช้ล็อกอิน)
/// แทน demo token ของ Day 2 — ยังไม่เปิด SSL Pinning/Crypto (ทำใน Stage ถัดไป)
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

  // 2) log request/response เฉพาะใน debug mode (ปิดอัตโนมัติเมื่อ build release)
  if (kDebugMode) {
    dio.interceptors.add(LogInterceptor(responseBody: true));
  }

  return dio;
}
