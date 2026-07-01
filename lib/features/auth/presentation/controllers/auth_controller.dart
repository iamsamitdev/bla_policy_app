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

  /// แก้ไขข้อมูลส่วนตัว → PUT /auth/me → อัปเดต state เป็น user ใหม่
  Future<void> updateProfile({
    required String displayName,
    String? phone,
  }) async {
    final updated = await ref.read(authRepositoryProvider).updateProfile(
          displayName: displayName,
          phone: phone,
        );
    state = AsyncValue.data(updated);
  }

  /// เปลี่ยนรหัสผ่าน → POST /auth/change-password
  /// ถ้าสำเร็จและเคยบันทึก credentials สำหรับ Biometric/PIN ไว้
  /// จะอัปเดตรหัสผ่านที่เก็บด้วย เพื่อให้เข้าสู่ระบบเร็วยังใช้งานได้
  Future<String> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final message = await ref.read(authRepositoryProvider).changePassword(
          currentPassword: currentPassword,
          newPassword: newPassword,
        );
    final storage = ref.read(secureStorageProvider);
    final saved = await storage.getBiometricCredentials();
    if (saved != null) {
      await storage.saveBiometricCredentials(saved.username, newPassword);
    }
    return message;
  }

  Future<void> logout() async {
    await ref.read(secureStorageProvider).deleteToken();
    state = const AsyncValue.data(null);
  }
}
