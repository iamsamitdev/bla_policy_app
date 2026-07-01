import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/icons/app_icons.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../claim/presentation/widgets/file_claim_sheet.dart';
import '../../domain/policy.dart';

/// หน้ารายละเอียดกรมธรรม์
/// Day 1: รับ Policy ที่ส่งมาแล้วแสดงผล (ข้อมูลคงที่บางส่วนเป็น mock)
/// Day 2: จะดึงรายละเอียดเต็มจาก API ตาม id
class PolicyDetailPage extends ConsumerWidget {
  final Policy policy;
  const PolicyDetailPage({super.key, required this.policy});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final user = ref.watch(authControllerProvider).valueOrNull;
    final displayName = user?.displayName ?? l.insuredLabel;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(l.policyDetailsTitle,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // การ์ดหัว gradient
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppColors.headerGradient,
              borderRadius: BorderRadius.circular(AppSpacing.rLg),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _MiniBadge(label: policy.status.label(l), status: policy.status),
                const SizedBox(height: 12),
                Text(policy.planName,
                    style: AppType.h2.copyWith(color: Colors.white)),
                const SizedBox(height: 2),
                Text(policy.policyNumber,
                    style: AppType.caption.copyWith(color: Colors.white70)),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(AppSpacing.rMd),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.coverageAmountLabel,
                          style:
                              AppType.caption.copyWith(color: Colors.white70)),
                      const SizedBox(height: 4),
                      Text('฿500,000',
                          style:
                              AppType.display.copyWith(color: Colors.white)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(l.policyInfoSectionTitle, style: AppType.h3),
                ),
                const SizedBox(height: 8),
                const Divider(),
                _row(l.insuredLabel, displayName),
                _row(l.premiumLabel, l.premiumPerYear(policy.premium.toStringAsFixed(0))),
                _row(l.startDateLabel, l.startDateMock),
                _row(l.endDateLabel, l.endDateMock),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: AppButton.secondary(
                    label: l.payPremium,
                    icon: HugeIcons.strokeRoundedCreditCard,
                    onPressed: () {}),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppButton.primary(
                    label: l.fileClaim,
                    icon: HugeIcons.strokeRoundedNoteAdd,
                    onPressed: () => showFileClaimSheet(context,
                        policyId: policy.id, policyName: policy.planName)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppType.body),
          Text(value, style: AppType.bodyStrong),
        ],
      ),
    );
  }
}

class _MiniBadge extends StatelessWidget {
  final String label;
  final PolicyStatus status;
  const _MiniBadge({required this.label, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(AppSpacing.rPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
                color: Colors.white, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(label,
              style: AppType.tiny.copyWith(
                  color: Colors.white, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
