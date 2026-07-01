import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/icons/app_icons.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/date_format.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/gradient_header.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../data/claim_repository.dart';
import '../../domain/claim_record.dart';
import '../widgets/file_claim_sheet.dart';

/// แปลงสถานะสินไหม → โทนสี + ไอคอน (กฎการแสดงผลรวมไว้ที่เดียว)
BadgeTone claimTone(ClaimStatus s) => switch (s) {
      ClaimStatus.approved => BadgeTone.success,
      ClaimStatus.reviewing => BadgeTone.pending,
      ClaimStatus.submitted => BadgeTone.info,
      ClaimStatus.rejected => BadgeTone.danger,
    };

AppIconData claimIcon(ClaimStatus s) => switch (s) {
      ClaimStatus.approved => HugeIcons.strokeRoundedCheckmarkCircle02,
      ClaimStatus.reviewing => HugeIcons.strokeRoundedClock01,
      ClaimStatus.submitted => HugeIcons.strokeRoundedNoteAdd,
      ClaimStatus.rejected => HugeIcons.strokeRoundedCancelCircle,
    };

/// หน้าสินไหม — สรุป + ประวัติการยื่น (Day 2: ดึงจาก API จริง)
class ClaimsPage extends ConsumerWidget {
  const ClaimsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final asyncClaims = ref.watch(claimListProvider);
    final claims = asyncClaims.valueOrNull ?? const <ClaimRecord>[];

    final approvedSum = claims
        .where((c) => c.status == ClaimStatus.approved)
        .fold<double>(0, (s, c) => s + c.amount);

    return Column(
      children: [
        GradientHeader(
          title: l.claimsTitle,
          subtitle: l.claimsSubtitle,
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async => ref.invalidate(claimListProvider),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              children: [
                Row(
                  children: [
                    Expanded(
                        child: _Stat(
                            label: l.totalClaimsLabel,
                            value: l.claimsCountLabel(claims.length))),
                    const SizedBox(width: 12),
                    Expanded(
                        child: _Stat(
                            label: l.approvedLabel,
                            value: '฿${money(approvedSum)}',
                            valueColor: AppColors.successFg)),
                  ],
                ),
                const SizedBox(height: 14),
                AppButton.primary(
                    label: l.fileNewClaimButton,
                    icon: HugeIcons.strokeRoundedAdd01,
                    onPressed: () => showFileClaimSheet(context)),
                const SizedBox(height: 8),
                SectionLabel(l.claimHistorySection),
                ...asyncClaims.when(
                  loading: () => List.generate(
                    3,
                    (_) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Skeletonizer(child: _ClaimCard(_fakeClaim)),
                    ),
                  ),
                  error: (e, _) => [
                    Padding(
                      padding: const EdgeInsets.only(top: 24),
                      child: Center(child: Text(l.loadFailedClaims('$e'))),
                    )
                  ],
                  data: (list) => list.isEmpty
                      ? [
                          Padding(
                            padding: const EdgeInsets.only(top: 30),
                            child: Center(child: Text(l.noClaimHistory)),
                          )
                        ]
                      : list
                          .map((c) => Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: _ClaimCard(c),
                              ))
                          .toList(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

final _fakeClaim = ClaimRecord(
  claimRef: 'CLM-000000',
  policyNumber: 'BLA-2569-0000',
  amount: 0,
  status: ClaimStatus.approved,
  submittedAt: DateTime(2569),
);

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  const _Stat({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppType.caption),
          const SizedBox(height: 4),
          Text(value, style: AppType.h1.copyWith(color: valueColor)),
        ],
      ),
    );
  }
}

class _ClaimCard extends StatelessWidget {
  final ClaimRecord c;
  const _ClaimCard(this.c);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final tone = claimTone(c.status);
    return AppCard(
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                    color: _bg(tone),
                    borderRadius: BorderRadius.circular(10)),
                child:
                    HugeIcon(icon: claimIcon(c.status), size: 20, color: _fg(tone)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.claimRequestLabel, style: AppType.bodyStrong),
                    const SizedBox(height: 2),
                    Text(c.policyNumber, style: AppType.caption),
                  ],
                ),
              ),
              StatusBadge(label: c.status.label(l), tone: tone),
            ],
          ),
          const Divider(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${c.claimRef} · ${thaiDate(c.submittedAt)}',
                  style: AppType.caption),
              Text('฿${money(c.amount)}', style: AppType.h3),
            ],
          ),
        ],
      ),
    );
  }

  Color _bg(BadgeTone t) => switch (t) {
        BadgeTone.success => AppColors.successBg,
        BadgeTone.pending => AppColors.pendingBg,
        BadgeTone.danger => AppColors.dangerBg,
        _ => AppColors.infoBg,
      };
  Color _fg(BadgeTone t) => switch (t) {
        BadgeTone.success => AppColors.successFg,
        BadgeTone.pending => AppColors.pendingFg,
        BadgeTone.danger => AppColors.dangerFg,
        _ => AppColors.infoText,
      };
}
