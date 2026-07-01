import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../icons/app_icons.dart';
import '../l10n/l10n_ext.dart';
import '../theme/app_colors.dart';

/// Shell ของ Bottom Navigation 5 แท็บ (ใช้ StatefulShellRoute.indexedStack)
///
/// แต่ละแท็บมี Navigation Stack แยกของตัวเอง — เข้าไปดูรายละเอียดในแท็บหนึ่ง
/// แล้วสลับแท็บไปมา หน้าเดิมยังอยู่ (จุดเด่นของ StatefulShellRoute)
class HomeShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const HomeShell({super.key, required this.navigationShell});

  void _onTap(int index) {
    // กดแท็บเดิมซ้ำ → เด้งกลับ root ของแท็บนั้น
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final i = navigationShell.currentIndex;
    return Scaffold(
      body: navigationShell, // เนื้อหาของแท็บที่เลือกอยู่
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            height: 64,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(HugeIcons.strokeRoundedHome03, l.navHome, 0, i),
                _navItem(HugeIcons.strokeRoundedShield01, l.navPolicies, 1, i),
                _navItem(HugeIcons.strokeRoundedFile01, l.claimsTitle, 2, i),
                _navItem(HugeIcons.strokeRoundedCreditCard, l.paymentsPageTitle, 3, i),
                _navItem(HugeIcons.strokeRoundedUser, l.navProfile, 4, i),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(AppIconData icon, String label, int index, int currentIndex) {
    final isSelected = index == currentIndex;
    return Expanded(
      child: InkWell(
        onTap: () => _onTap(index),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // เส้น indicator ด้านบน
            Container(
              height: 3,
              width: 20,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 8),
            HugeIcon(
              icon: icon,
              color: isSelected ? AppColors.primary : AppColors.textSubtle,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? AppColors.primary : AppColors.textSubtle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
