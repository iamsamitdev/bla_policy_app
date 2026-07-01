// Basic smoke test — ตรวจว่าแอป (BlaApp) ขึ้นต้นได้โดยไม่ throw
// (แอปนี้ใช้ Riverpod + GoRouter + SharedPreferences จึงต้องห่อด้วย
// ProviderScope และ override sharedPreferencesProvider ก่อน pump)

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:bla_policy_companion/core/settings/settings_providers.dart';
import 'package:bla_policy_companion/main.dart';

void main() {
  testWidgets('BlaApp starts and shows splash screen',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
        child: const BlaApp(),
      ),
    );

    // ยังไม่ pumpAndSettle เพราะ router มี async redirect (splash → login/home)
    // แค่ยืนยันว่าแอป build ได้โดยไม่มี exception ก็เพียงพอสำหรับ smoke test
    // AuthController.build() มี delay 1200ms (แสดง splash) ต้อง pump ให้เกินเวลานั้น
    // ไม่ให้เหลือ pending timer ตอนจบ test
    await tester.pump(const Duration(milliseconds: 1300));

    expect(tester.takeException(), isNull);
  });
}

