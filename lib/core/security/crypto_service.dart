import 'package:encrypt/encrypt.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'crypto_service.g.dart';

/// บริการเข้ารหัส/ถอดรหัสข้อความด้วย AES (application-level encryption)
///
/// ใช้เข้ารหัส payload ที่อ่อนไหวมากอีกชั้น แม้จะมี HTTPS + SSL Pinning แล้ว
/// (เผื่อ payload หลุดออกไปก็อ่านไม่ได้)
class CryptoService {
  final Encrypter _encrypter;
  final IV _iv;

  CryptoService(String key)
      : _encrypter = Encrypter(AES(Key.fromUtf8(key), mode: AESMode.cbc)),
        _iv = IV.fromLength(16);

  /// เข้ารหัสก่อนส่งขึ้น API
  String encryptText(String plainText) =>
      _encrypter.encrypt(plainText, iv: _iv).base64;

  /// ถอดรหัสหลังรับจาก API
  String decryptText(String base64CipherText) =>
      _encrypter.decrypt(Encrypted.fromBase64(base64CipherText), iv: _iv);
}

@riverpod
CryptoService cryptoService(CryptoServiceRef ref) {
  // ⚠️ key 32 ตัวอักษร (AES-256) — ห้าม hardcode ใน production เพราะ decompile เจอได้
  //    แนวทางจริง: รับ key จากเซิร์ฟเวอร์หลัง login แล้วเก็บใน Secure Storage,
  //    หรือฉีดด้วย --dart-define ตอน build, และใช้ IV สุ่มต่อ message
  return CryptoService('0123456789abcdef0123456789abcdef');
}
