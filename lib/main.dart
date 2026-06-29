import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'features/auth/presentation/pages/splash_page.dart';

void main() {
  // ครอบแอปด้วย ProviderScope เพื่อให้ Riverpod ทำงานได้ทั้งแอป
  runApp(const ProviderScope(child: BlaApp()));
}

class BlaApp extends StatelessWidget {
  const BlaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BLA Policy Companion',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashPage(),
    );
  }
}
