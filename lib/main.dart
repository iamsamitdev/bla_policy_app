import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';

void main() {
  // ครอบแอปด้วย ProviderScope เพื่อให้ Riverpod ทำงานได้ทั้งแอป
  runApp(const ProviderScope(child: BlaApp()));
}

/// Day 3: ใช้ MaterialApp.router + GoRouter (พร้อม Route Guard ผูกกับ Auth State)
class BlaApp extends ConsumerWidget {
  const BlaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: 'BLA Policy Companion',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: router,
      // scrim ทึบคลุมพื้นที่ status bar ทุกหน้า: ป้องกันเนื้อหาที่เลื่อนขึ้น
      // ไปซ้อนกับนาฬิกา/ไอคอนระบบ และคงไอคอน status bar เป็นสีขาว
      builder: (context, child) {
        final topInset = MediaQuery.paddingOf(context).top;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light.copyWith(
            statusBarColor: Colors.transparent,
            systemNavigationBarColor: AppColors.card,
            systemNavigationBarIconBrightness: Brightness.dark,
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
