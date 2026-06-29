import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

/// กล่องคำใบ้/หมายเหตุเล็ก ๆ (เช่น "บัญชีทดสอบ: ...", เคล็ดลับรหัสผ่าน)
class InfoHint extends StatelessWidget {
  final String text;
  final IconData icon;
  const InfoHint(this.text, {super.key, this.icon = Icons.lightbulb_outline});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppSpacing.rSm),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.textSubtle),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: AppType.caption)),
        ],
      ),
    );
  }
}
