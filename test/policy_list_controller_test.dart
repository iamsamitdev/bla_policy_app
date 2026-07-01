import 'package:bla_policy_companion/features/policy/data/policy_repository.dart';
import 'package:bla_policy_companion/features/policy/domain/policy.dart';
import 'package:bla_policy_companion/features/policy/presentation/controllers/policy_list_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

/// สร้าง "ของปลอม" ของ PolicyRepository ที่ควบคุมพฤติกรรมได้
class MockPolicyRepository extends Mock implements PolicyRepository {}

void main() {
  late MockPolicyRepository repo;

  setUp(() => repo = MockPolicyRepository());

  /// สร้าง ProviderContainer ที่ override repository เป็น mock
  /// (ตัดทั้งลูกโซ่ที่อยู่ใต้ repository เช่น Dio/network ออก — ทดสอบเร็ว ไม่ต้องต่อเน็ต)
  ProviderContainer makeContainer() {
    final container = ProviderContainer(overrides: [
      policyRepositoryProvider.overrideWithValue(repo),
    ]);
    addTearDown(container.dispose);
    return container;
  }

  const sample = [
    Policy(
        id: 'P001',
        planName: 'BLA ตลอดชีพ',
        policyNumber: 'BLA-1',
        premium: 1000,
        status: PolicyStatus.active),
    Policy(
        id: 'P002',
        planName: 'BLA สะสมทรัพย์',
        policyNumber: 'BLA-2',
        premium: 2000,
        status: PolicyStatus.lapsed),
  ];

  test('policyList คืนรายการเมื่อ repository สำเร็จ', () async {
    when(() => repo.fetchPolicies()).thenAnswer((_) async => sample);

    final container = makeContainer();
    final result = await container.read(policyListProvider.future);

    expect(result, sample);
    verify(() => repo.fetchPolicies()).called(1);
  });

  test('policyList เป็น error เมื่อ repository ล้มเหลว', () async {
    when(() => repo.fetchPolicies()).thenThrow(Exception('เครือข่ายล่ม'));

    final container = makeContainer();

    await expectLater(
      container.read(policyListProvider.future),
      throwsA(isA<Exception>()),
    );
    expect(container.read(policyListProvider).hasError, isTrue);
  });

  test('filteredPolicyList กรองตามคำค้นหาได้ถูกต้อง', () async {
    when(() => repo.fetchPolicies()).thenAnswer((_) async => sample);

    final container = makeContainer();
    await container.read(policyListProvider.future);

    // ค้นหา "ตลอดชีพ" → เหลือ 1 รายการ
    container.read(policySearchProvider.notifier).update('ตลอดชีพ');
    final filtered = container.read(filteredPolicyListProvider);

    expect(filtered.length, 1);
    expect(filtered.first.id, 'P001');
  });

  test('filteredPolicyList กรองตามสถานะได้ถูกต้อง', () async {
    when(() => repo.fetchPolicies()).thenAnswer((_) async => sample);

    final container = makeContainer();
    await container.read(policyListProvider.future);

    container.read(policyStatusFilterProvider.notifier).select(PolicyStatus.lapsed);
    final filtered = container.read(filteredPolicyListProvider);

    expect(filtered.length, 1);
    expect(filtered.first.status, PolicyStatus.lapsed);
  });
}
