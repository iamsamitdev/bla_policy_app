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

  Future<void> saveToken(String token) =>
      _storage.write(key: _keyToken, value: token);

  Future<String?> readToken() => _storage.read(key: _keyToken);

  Future<void> deleteToken() => _storage.delete(key: _keyToken);
}

@riverpod
SecureStorageService secureStorage(SecureStorageRef ref) {
  return SecureStorageService(const FlutterSecureStorage());
}
