import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/router/app_router.dart';
import 'core/settings/settings_providers.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_palette.dart';
import 'core/theme/app_theme.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  // ต้อง ensureInitialized ก่อนเรียก plugin (SharedPreferences) นอก runApp
  WidgetsFlutterBinding.ensureInitialized();

  // โหลดค่าตั้งค่าครั้งเดียว แล้วฉีดเข้า Riverpod ผ่าน override
  // (รูปแบบมาตรฐาน: ให้ provider อื่นอ่าน prefs แบบ synchronous ได้)
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const BlaApp(),
    ),
  );
}

/// Day 3: MaterialApp.router + GoRouter (Route Guard ผูกกับ Auth State)
/// + i18n (ไทย/อังกฤษ) + สลับโหมดสว่าง/มืด (ThemeMode) แบบ reactive ผ่าน Riverpod
class BlaApp extends ConsumerWidget {
  const BlaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final locale = ref.watch(localeControllerProvider);
    final themeMode = ref.watch(themeModeControllerProvider);

    return MaterialApp.router(
      title: 'BLA Policy Companion',
      debugShowCheckedModeBanner: false,
      // ธีมสว่าง/มืด — เปลี่ยนตาม themeModeControllerProvider
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      // i18n — ภาษาปัจจุบันจาก localeControllerProvider
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
      // scrim ทึบคลุมพื้นที่ status bar ทุกหน้า: กันเนื้อหาเลื่อนขึ้นไปซ้อนนาฬิกา/ไอคอนระบบ
      // และคง status bar เป็นแบรนด์ + ปรับ navigation bar ตามธีม
      builder: (context, child) {
        final topInset = MediaQuery.paddingOf(context).top;
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light.copyWith(
            statusBarColor: Colors.transparent,
            systemNavigationBarColor: context.palette.card,
            systemNavigationBarIconBrightness:
                isDark ? Brightness.light : Brightness.dark,
          ),
          child: Stack(
            children: [
              if (child != null) child,
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: topInset,
                child: const ColoredBox(color: AppColors.primaryLight),
              ),
            ],
          ),
        );
      },
    );
  }
}
