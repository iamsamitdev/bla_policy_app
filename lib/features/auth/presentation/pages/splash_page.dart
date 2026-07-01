import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_logo.dart';

/// หน้า Splash — โลโก้กลางจอบนพื้น gradient + แถบโหลด
///
/// Day 3: เป็น "หน้าจอเปล่า" ที่แสดงระหว่างรอกู้ session (อ่าน token / GET /auth/me)
/// การเด้งไป /home หรือ /login ทำโดย Route Guard (redirect) ใน app_router — ไม่ navigate เอง
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.headerGradient),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 3),
              const AppLogo(full: true, size: 240, radius: 40),
              const SizedBox(height: 22),
              Text(
                'POLICY COMPANION',
                style: AppType.label.copyWith(
                  color: Colors.white70,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(flex: 3),
              SizedBox(
                width: 180,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: const LinearProgressIndicator(
                    minHeight: 3,
                    backgroundColor: Colors.white24,
                    valueColor: AlwaysStoppedAnimation(AppColors.cyan),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text('v1.0.0',
                  style: AppType.caption.copyWith(color: Colors.white60)),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
