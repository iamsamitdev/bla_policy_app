import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'secure_storage.g.dart';

/// บริการเก็บข้อมูลความลับ (token) แบบเข้ารหัสด้วย Keychain (iOS) / Keystore (Android)
///
/// ห้ามเก็บ token/รหัสผ่านใน SharedPreferences (plain text — เครื่อง root/jailbreak อ่านได้)
class SecureStorageService {
  final FlutterSecureStorage _storage;
  SecureStorageService(this._storage);

  static const _keyToken = 'auth_token';
  static const _keyBioUsername = 'bio_username';
  static const _keyBioPassword = 'bio_password';
  static const _keyPin = 'user_pin';

  // === Token Management ===
  Future<void> saveToken(String token) =>
      _storage.write(key: _keyToken, value: token);

  Future<String?> readToken() => _storage.read(key: _keyToken);

  Future<void> deleteToken() => _storage.delete(key: _keyToken);

  // === Biometric Credentials Management ===
  /// บันทึก username/password สำหรับ biometric login
  Future<void> saveBiometricCredentials(String username, String password) async {
    await _storage.write(key: _keyBioUsername, value: username);
    await _storage.write(key: _keyBioPassword, value: password);
  }

  /// ดึง username/password สำหรับ biometric login
  Future<({String username, String password})?> getBiometricCredentials() async {
    final username = await _storage.read(key: _keyBioUsername);
    final password = await _storage.read(key: _keyBioPassword);
    if (username == null || password == null) return null;
    return (username: username, password: password);
  }

  /// ตรวจสอบว่ามีข้อมูล biometric ที่บันทึกไว้หรือไม่
  Future<bool> hasBiometricCredentials() async {
    final username = await _storage.read(key: _keyBioUsername);
    return username != null;
  }

  /// ลบข้อมูล biometric credentials
  Future<void> clearBiometricCredentials() async {
    await _storage.delete(key: _keyBioUsername);
    await _storage.delete(key: _keyBioPassword);
  }

  // === PIN Management ===
  /// บันทึก PIN (6 หลัก)
  Future<void> savePin(String pin) => _storage.write(key: _keyPin, value: pin);

  /// ดึง PIN ที่บันทึกไว้
  Future<String?> getPin() => _storage.read(key: _keyPin);

  /// ตรวจสอบว่ามี PIN ตั้งไว้หรือไม่
  Future<bool> hasPin() async {
    final pin = await _storage.read(key: _keyPin);
    return pin != null;
  }

  /// ลบ PIN
  Future<void> clearPin() => _storage.delete(key: _keyPin);

  /// ตรวจสอบ PIN ถูกต้องหรือไม่
  Future<bool> verifyPin(String pin) async {
    final saved = await getPin();
    return saved == pin;
  }
}

@riverpod
SecureStorageService secureStorage(SecureStorageRef ref) {
  return SecureStorageService(const FlutterSecureStorage());
}
