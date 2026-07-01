import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../domain/auth_user.dart';

part 'auth_repository.g.dart';

/// Repository การยืนยันตัวตน — เรียก API จริงผ่าน Dio
///
/// บัญชีทดสอบ (seed ใน API): username = customer, password = 1234
class AuthRepository {
  final Dio _dio;
  AuthRepository(this._dio);

  /// เข้าสู่ระบบ — POST /auth/login → { token, user }
  Future<LoginResult> login(String username, String password) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/login',
        data: {'username': username, 'password': password},
      );
      return LoginResult.fromJson(response.data!);
    } on DioException catch (e) {
      // ใช้ข้อความจากเซิร์ฟเวอร์ถ้ามี (เช่น "ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง")
      final data = e.response?.data;
      final serverMsg = data is Map<String, dynamic> ? data['message'] as String? : null;
      throw ApiException(serverMsg ?? mapDioError(e).message,
          statusCode: e.response?.statusCode);
    }
  }

  /// กู้ session ตอนเปิดแอป — GET /auth/me (AuthInterceptor แนบ token ให้อัตโนมัติ)
  Future<AuthUser?> getCurrentUser(String token) async {
    if (token.isEmpty) return null;
    try {
      final response = await _dio.get<Map<String, dynamic>>('/auth/me');
      return AuthUser.fromJson(response.data!);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) return null; // token หมดอายุ → ถือว่ายังไม่ล็อกอิน
      throw mapDioError(e);
    }
  }

  /// แก้ไขข้อมูลส่วนตัว — PUT /auth/me → AuthUser ที่อัปเดตแล้ว
  /// (AuthInterceptor แนบ Bearer token ให้อัตโนมัติ)
  Future<AuthUser> updateProfile({
    required String displayName,
    String? phone,
  }) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        '/auth/me',
        data: {'displayName': displayName, 'phone': phone},
      );
      return AuthUser.fromJson(response.data!);
    } on DioException catch (e) {
      throw _serverError(e);
    }
  }

  /// เปลี่ยนรหัสผ่าน — POST /auth/change-password → ข้อความแจ้งผล
  /// เซิร์ฟเวอร์ตรวจรหัสเดิมก่อน (400 ถ้าไม่ถูกต้อง)
  Future<String> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/change-password',
        data: {
          'currentPassword': currentPassword,
          'newPassword': newPassword,
        },
      );
      return response.data?['message'] as String? ?? 'เปลี่ยนรหัสผ่านสำเร็จ';
    } on DioException catch (e) {
      throw _serverError(e);
    }
  }

  /// สมัครสมาชิก — POST /auth/register (email = username) → { token, user }
  Future<LoginResult> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/register',
        data: {
          'name': name,
          'email': email,
          'phone': phone,
          'password': password,
        },
      );
      return LoginResult.fromJson(response.data!);
    } on DioException catch (e) {
      throw _serverError(e);
    }
  }

  /// ขอลิงก์รีเซ็ตรหัสผ่าน — POST /auth/forgot-password → ข้อความแจ้งผล
  Future<String> forgotPassword(String email) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/forgot-password',
        data: {'email': email},
      );
      return response.data?['message'] as String? ?? 'ส่งคำขอแล้ว';
    } on DioException catch (e) {
      throw _serverError(e);
    }
  }

  /// ตั้งรหัสผ่านใหม่ — POST /auth/reset-password → ข้อความแจ้งผล
  Future<String> resetPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/reset-password',
        data: {'email': email, 'password': password},
      );
      return response.data?['message'] as String? ?? 'ตั้งรหัสผ่านใหม่สำเร็จ';
    } on DioException catch (e) {
      throw _serverError(e);
    }
  }

  /// แปลง error โดยใช้ข้อความจากเซิร์ฟเวอร์ถ้ามี (เช่น "อีเมลนี้ถูกใช้สมัครแล้ว")
  ApiException _serverError(DioException e) {
    final data = e.response?.data;
    final msg = data is Map<String, dynamic> ? data['message'] as String? : null;
    return ApiException(msg ?? mapDioError(e).message,
        statusCode: e.response?.statusCode);
  }
}

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) =>
    AuthRepository(ref.watch(dioClientProvider));
