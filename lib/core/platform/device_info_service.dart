import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_info_service.g.dart';

/// เรียกความสามารถ Native ผ่าน **Platform Channel (MethodChannel)**
///
/// ชื่อ channel ต้องตรงกันทั้งฝั่ง Dart และฝั่ง Native (Kotlin/Swift)
class DeviceInfoService {
  static const _channel = MethodChannel('com.bla.policy/device');

  /// ยืนยันตัวตนด้วย Biometric (ลายนิ้วมือ/ใบหน้า) — คืน true ถ้าผ่าน
  Future<bool> authenticateBiometric() async {
    try {
      final ok = await _channel.invokeMethod<bool>('authenticateBiometric');
      return ok ?? false;
    } on PlatformException {
      // ผู้ใช้ยกเลิก / ยืนยันไม่ผ่าน / อุปกรณ์ไม่รองรับ
      return false;
    } on MissingPluginException {
      // ยังไม่ได้ทำฝั่ง Native ของแพลตฟอร์มนี้ (เช่น iOS ที่ยังไม่ wire)
      throw Exception('อุปกรณ์นี้ยังไม่รองรับการยืนยันด้วย Biometric');
    }
  }

  /// ตัวอย่าง: ดึง Device ID จาก Native (สาธิตการรับค่ากลับจาก MethodChannel)
  Future<String> getDeviceId() async {
    try {
      final id = await _channel.invokeMethod<String>('getDeviceId');
      return id ?? 'unknown';
    } on PlatformException {
      return 'unknown';
    }
  }
}

@riverpod
DeviceInfoService deviceInfoService(DeviceInfoServiceRef ref) =>
    DeviceInfoService();
