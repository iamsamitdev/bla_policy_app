import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';

/// สวิตช์เปิด/ปิด SSL Pinning
///
/// ตั้ง `false` เพื่อปิดชั่วคราว (เช่น ตอน cert ของ Render หมุนเวียนแล้วเชื่อมต่อไม่ได้
/// หรือทดสอบผ่าน proxy) โดยไม่ต้องแก้ logic
const bool kEnableSslPinning = true;

/// SHA-256 (base64) ของ **certificate (DER)** ที่เชื่อถือ — เทียบกับค่าที่ Dart คำนวณจาก
/// `base64(sha256(cert.der))` ของ leaf certificate ที่เซิร์ฟเวอร์ส่งมา
///
/// วิธีดึงค่าใหม่ (รันบนเครื่อง dev):
/// ```bash
/// echo | openssl s_client -connect bla-mock-api.onrender.com:443 \
///   -servername bla-mock-api.onrender.com 2>/dev/null \
///   | openssl x509 -outform der | openssl dgst -sha256 -binary | openssl base64
/// ```
///
/// ⚠️ นี่คือ **Certificate Pinning ของ leaf** — cert ของ Render (Google Trust Services)
/// หมดอายุ ~24 ส.ค. 2026 เมื่อ **ต่ออายุ cert ค่านี้จะเปลี่ยน** ต้องอัปเดต pin ใหม่
/// (ไม่งั้นแอปจะเชื่อมต่อไม่ได้) — production ควรใช้ **Public Key (SPKI) Pinning + pin สำรอง**
/// ผ่านแพ็กเกจสำเร็จรูป เช่น `http_certificate_pinning`
const Set<String> _pinnedCertSha256 = {
  // leaf ปัจจุบันของ bla-mock-api.onrender.com
  'svZQ+GWVBhyE3yjb5e+PnpdDsH4n9mfjjx4Alk3gH5o=',
  // (เว้นที่ไว้สำหรับ pin สำรอง / ค่าใหม่ตอนต่ออายุ cert)
};

/// ใส่ SSL Pinning ให้ Dio — ปฏิเสธการเชื่อมต่อทันทีหาก fingerprint ไม่ตรง (กัน MITM)
///
/// ใช้ `IOHttpClientAdapter.validateCertificate` ซึ่งถูกเรียกทุกการเชื่อมต่อ
/// (ทั้ง cert ที่ผ่าน/ไม่ผ่าน CA) จึง pin ได้แม้ cert ถูกต้องตามปกติ
void applySslPinning(Dio dio) {
  if (!kEnableSslPinning) return;
  dio.httpClientAdapter = IOHttpClientAdapter(
    validateCertificate: (X509Certificate? cert, String host, int port) {
      if (cert == null) return false;
      final fingerprint = base64.encode(sha256.convert(cert.der).bytes);
      return _pinnedCertSha256.contains(fingerprint);
    },
  );
}
