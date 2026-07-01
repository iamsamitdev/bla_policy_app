import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'settings_providers.g.dart';

/// อินสแตนซ์ SharedPreferences ที่โหลดครั้งเดียวตอนเปิดแอป
///
/// รูปแบบมาตรฐาน: โหลดใน main() แบบ async แล้ว override provider นี้ด้วย
/// ค่าจริง เพื่อให้ controller อื่นอ่านค่าแบบ synchronous ได้ (ไม่ต้อง await)
/// ดู main.dart → ProviderScope(overrides: [sharedPreferencesProvider.overrideWithValue(prefs)])
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(SharedPreferencesRef ref) =>
    throw UnimplementedError('ต้อง override sharedPreferencesProvider ใน main()');

/// ตัวควบคุมภาษาของแอป (ไทย/อังกฤษ) — จำค่าไว้ด้วย SharedPreferences
@Riverpod(keepAlive: true)
class LocaleController extends _$LocaleController {
  static const _key = 'app_locale';

  @override
  Locale build() {
    final code = ref.watch(sharedPreferencesProvider).getString(_key) ?? 'th';
    return Locale(code);
  }

  bool get isThai => state.languageCode == 'th';

  Future<void> setLocale(String code) async {
    await ref.read(sharedPreferencesProvider).setString(_key, code);
    state = Locale(code);
  }

  Future<void> setThai(bool thai) => setLocale(thai ? 'th' : 'en');
}

/// ตัวควบคุมโหมดธีม (สว่าง/มืด) — จำค่าไว้ด้วย SharedPreferences
@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  static const _key = 'app_theme_mode';

  @override
  ThemeMode build() {
    final v = ref.watch(sharedPreferencesProvider).getString(_key) ?? 'light';
    return v == 'dark' ? ThemeMode.dark : ThemeMode.light;
  }

  bool get isDark => state == ThemeMode.dark;

  Future<void> setDark(bool dark) async {
    await ref
        .read(sharedPreferencesProvider)
        .setString(_key, dark ? 'dark' : 'light');
    state = dark ? ThemeMode.dark : ThemeMode.light;
  }
}
