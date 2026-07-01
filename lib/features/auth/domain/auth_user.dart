import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_user.freezed.dart';
part 'auth_user.g.dart';

/// ข้อมูลผู้ใช้ที่ล็อกอินอยู่ (ชั้น Domain)
@freezed
class AuthUser with _$AuthUser {
  const AuthUser._();

  const factory AuthUser({
    required String id,
    required String displayName,
    required String role,
    String? phone,
  }) = _AuthUser;

  factory AuthUser.fromJson(Map<String, dynamic> json) =>
      _$AuthUserFromJson(json);

  /// ป้ายบทบาทภาษาไทย (แอปนี้เป็นฝั่งลูกค้า)
  String get roleLabel => role == 'customer' ? 'ลูกค้า' : role;

  /// เบอร์โทรสำหรับแสดงผล (ถ้ายังไม่ได้ระบุจะขึ้นขีด)
  String get phoneOrDash => (phone == null || phone!.isEmpty) ? '-' : phone!;
}

/// ผลลัพธ์การเข้าสู่ระบบ (token + ข้อมูลผู้ใช้) — ตรงกับ response ของ POST /auth/login
@freezed
class LoginResult with _$LoginResult {
  const factory LoginResult({
    required AuthUser user,
    required String token,
  }) = _LoginResult;

  factory LoginResult.fromJson(Map<String, dynamic> json) =>
      _$LoginResultFromJson(json);
}
