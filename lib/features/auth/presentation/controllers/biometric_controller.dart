import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/platform/device_info_service.dart';

part 'biometric_controller.g.dart';

/// Controller ยืนยันตัวตนด้วย Biometric ผ่าน Platform Channel
///
/// ห่อการเรียก Native ด้วย AsyncValue เพื่อให้ UI ใช้ loading/error/data ได้ตามปกติ
/// (Native call ก็คือ Future ที่ห่อด้วย AsyncValue เหมือนการเรียก API)
@riverpod
class BiometricController extends _$BiometricController {
  @override
  FutureOr<bool> build() => false; // ยังไม่ผ่านการยืนยัน

  /// ยืนยันตัวตนด้วย Biometric และ return ผลลัพธ์กลับมาตรงๆ
  /// (ไม่ต้องเซ็ต state เพื่อหลีกเลี่ยง "Future already completed" error)
  Future<bool> authenticate() async {
    try {
      final result = await ref.read(deviceInfoServiceProvider).authenticateBiometric();
      return result;
    } catch (e) {
      return false;
    }
  }
}
