import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/storage/secure_storage.dart';
import '../../data/auth_repository.dart';
import '../../domain/auth_user.dart';

part 'auth_controller.g.dart';

/// แหล่งความจริงเดียวของสถานะผู้ใช้ (single source of truth)
///
/// keepAlive: true เพราะต้องอยู่ตลอดอายุแอป
/// - build()  : โหลด user จาก token ที่เก็บไว้ (กู้ session ตอนเปิดแอป)
/// - login()  : เข้าสู่ระบบ → เก็บ token → state เป็น user
/// - logout() : ลบ token → state เป็น null (ทั้งแอป redirect ไป login แบบ reactive)
@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  Future<AuthUser?> build() async {
    // หน่วงเล็กน้อยตอนเปิดแอป เพื่อให้หน้า Splash แสดงสักครู่ (UX)
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    final token = await ref.watch(secureStorageProvider).readToken();
    if (token == null) return null;
    return ref.watch(authRepositoryProvider).getCurrentUser(token);
  }

  Future<void> login(String username, String password, {bool rememberForBiometric = false}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final result =
          await ref.read(authRepositoryProvider).login(username, password);
      await ref.read(secureStorageProvider).saveToken(result.token);
      
      // บันทึก credentials สำหรับ biometric login (ถ้าผู้ใช้เลือก)
      if (rememberForBiometric) {
        await ref.read(secureStorageProvider).saveBiometricCredentials(username, password);
      }
      
      return result.user;
    });
  }

  Future<void> logout() async {
    await ref.read(secureStorageProvider).deleteToken();
    state = const AsyncValue.data(null);
  }
}
