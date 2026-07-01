import 'package:bla_policy_companion/core/storage/secure_storage.dart';
import 'package:bla_policy_companion/features/auth/data/auth_repository.dart';
import 'package:bla_policy_companion/features/auth/domain/auth_user.dart';
import 'package:bla_policy_companion/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockSecureStorage extends Mock implements SecureStorageService {}

void main() {
  late MockAuthRepository authRepo;
  late MockSecureStorage storage;

  setUp(() {
    authRepo = MockAuthRepository();
    storage = MockSecureStorage();
    // ค่าเริ่มต้น: ยังไม่มี token → build() คืน null
    when(() => storage.readToken()).thenAnswer((_) async => null);
    when(() => storage.saveToken(any())).thenAnswer((_) async {});
    when(() => storage.deleteToken()).thenAnswer((_) async {});
  });

  ProviderContainer makeContainer() {
    final container = ProviderContainer(overrides: [
      authRepositoryProvider.overrideWithValue(authRepo),
      secureStorageProvider.overrideWithValue(storage),
    ]);
    addTearDown(container.dispose);
    return container;
  }

  const user =
      AuthUser(id: 'C001', displayName: 'คุณสมชาย ใจดี', role: 'customer');

  test('เริ่มต้นไม่มี token → สถานะเป็น null (ยังไม่ล็อกอิน)', () async {
    final container = makeContainer();
    final result = await container.read(authControllerProvider.future);
    expect(result, isNull);
  });

  test('login สำเร็จ → เก็บ token และสถานะเป็น user', () async {
    when(() => authRepo.login('customer', '1234')).thenAnswer(
        (_) async => const LoginResult(user: user, token: 'tok-123'));

    final container = makeContainer();
    await container.read(authControllerProvider.future); // ให้ build เสร็จก่อน

    await container
        .read(authControllerProvider.notifier)
        .login('customer', '1234');

    expect(container.read(authControllerProvider).value?.id, 'C001');
    verify(() => storage.saveToken('tok-123')).called(1);
  });

  test('login ล้มเหลว → สถานะเป็น error และไม่เก็บ token', () async {
    when(() => authRepo.login(any(), any()))
        .thenThrow(Exception('ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง'));

    final container = makeContainer();
    await container.read(authControllerProvider.future);

    await container.read(authControllerProvider.notifier).login('x', 'y');

    expect(container.read(authControllerProvider).hasError, isTrue);
    verifyNever(() => storage.saveToken(any()));
  });
}
