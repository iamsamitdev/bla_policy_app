import 'package:dio/dio.dart';

import '../security/crypto_service.dart';

/// Interceptor เข้ารหัส request body และถอดรหัส response body อัตโนมัติ
///
/// ใช้คู่กับ [CryptoService] — เสียบเข้า Dio เพื่อให้ทุก request/response ที่เป็น String
/// ถูกเข้ารหัส/ถอดรหัสโดยที่ชั้น Repository ไม่ต้องรู้
///
/// หมายเหตุ: ทำงานเฉพาะเมื่อ payload เป็น String — API ปัจจุบันส่ง/รับเป็น JSON (Map)
/// interceptor นี้จึงเป็น no-op สำหรับ API ตอนนี้ (โครงไว้สาธิตแนวคิด + พร้อมใช้เมื่อ
/// backend รองรับ encrypted payload)
class CryptoInterceptor extends Interceptor {
  final CryptoService crypto;
  CryptoInterceptor(this.crypto);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.data is String) {
      options.data = crypto.encryptText(options.data as String);
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (response.data is String) {
      response.data = crypto.decryptText(response.data as String);
    }
    handler.next(response);
  }
}
