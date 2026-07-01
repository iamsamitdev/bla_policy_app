import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/icons/app_icons.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/settings/settings_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/gradient_header.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';

/// หน้าโปรไฟล์ — ข้อมูลผู้ใช้ + เมนูบัญชี + การตั้งค่า
/// Day 3 Stage 3: แก้ไขโปรไฟล์จริง, ลิงก์เมนูใช้งานได้ทั้งหมด,
/// เปลี่ยนรหัสผ่าน, สลับภาษา (ไทย/EN) และสลับโหมดสว่าง/มืด — เก็บค่าด้วย SharedPreferences
class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  bool _noti = true; // การแจ้งเตือน — เดโม (local)

  void _toast(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final p = context.palette;
    final user = ref.watch(authControllerProvider).valueOrNull;
    final displayName = user?.displayName ?? 'ผู้ใช้';
    final roleLabel = user?.roleLabel ?? 'ลูกค้า';

    // ค่าจาก provider (reactive + persisted)
    final isThai = ref.watch(localeControllerProvider).languageCode == 'th';
    final isDark = ref.watch(themeModeControllerProvider) == ThemeMode.dark;

    return Column(
      children: [
        GradientHeader(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white24,
                backgroundImage: AssetImage('assets/images/bla_avatar.png'),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(displayName,
                        style: AppType.h2.copyWith(color: Colors.white)),
                    Text('$roleLabel · BLA Insurance',
                        style: AppType.caption.copyWith(color: Colors.white70)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.rPill)),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        const HugeIcon(
                            icon: HugeIcons.strokeRoundedCheckmarkBadge01,
                            size: 13,
                            color: Colors.white),
                        const SizedBox(width: 4),
                        Text(l.verifiedBadge,
                            style: AppType.tiny.copyWith(color: Colors.white)),
                      ]),
                    ),
                  ],
                ),
              ),
              // ปุ่มแก้ไข → หน้าแก้ไขข้อมูลส่วนตัว
              CircleHeaderButton(
                icon: HugeIcons.strokeRoundedEdit02,
                onTap: () => context.push('/edit-profile'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            children: [
              SectionLabel(l.accountSection),
              _MenuCard(
                children: [
                  _NavRow(
                    icon: HugeIcons.strokeRoundedUser,
                    label: l.menuPersonalInfo,
                    onTap: () => context.push('/edit-profile'),
                  ),
                  _divider(p),
                  _NavRow(
                    icon: HugeIcons.strokeRoundedShield01,
                    label: l.menuMyPolicies,
                    onTap: () => context.go('/policies'),
                  ),
                  _divider(p),
                  _NavRow(
                    icon: HugeIcons.strokeRoundedClock01,
                    label: l.menuPaymentHistory,
                    onTap: () => context.go('/payments'),
                  ),
                ],
              ),
              SectionLabel(l.settingsSection),
              _MenuCard(
                children: [
                  _ToggleRow(
                    icon: HugeIcons.strokeRoundedNotification02,
                    label: l.notifications,
                    value: _noti,
                    onChanged: (v) => setState(() => _noti = v),
                  ),
                  _divider(p),
                  _NavRow(
                    icon: HugeIcons.strokeRoundedSquareLock01,
                    label: l.changePassword,
                    onTap: () => context.push('/change-password'),
                  ),
                  _divider(p),
                  _NavRow(
                    icon: HugeIcons.strokeRoundedFingerPrintScan,
                    label: l.setupPin,
                    onTap: () => context.push('/pin-setup'),
                  ),
                  _divider(p),
                  _SegmentRow(
                    icon: HugeIcons.strokeRoundedGlobe02,
                    label: l.language,
                    isThai: isThai,
                    onChanged: (thai) => ref
                        .read(localeControllerProvider.notifier)
                        .setThai(thai),
                  ),
                  _divider(p),
                  _ToggleRow(
                    icon: HugeIcons.strokeRoundedMoon02,
                    label: l.darkMode,
                    value: isDark,
                    onChanged: (v) => ref
                        .read(themeModeControllerProvider.notifier)
                        .setDark(v),
                  ),
                ],
              ),
              SectionLabel(l.helpSection),
              _MenuCard(
                children: [
                  _NavRow(
                    icon: HugeIcons.strokeRoundedCustomerService01,
                    label: l.helpContactAgent,
                    onTap: () => _toast(l.comingSoon),
                  ),
                  _divider(p),
                  _NavRow(
                    icon: HugeIcons.strokeRoundedHelpCircle,
                    label: l.helpFaq,
                    onTap: () => _toast(l.comingSoon),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _LogoutButton(
                label: l.logout,
                onTap: () =>
                    ref.read(authControllerProvider.notifier).logout(),
              ),
              const SizedBox(height: 14),
              Center(
                child: Text('BLA Policy Companion · v1.0.0',
                    style: AppType.caption.copyWith(color: p.textSubtle)),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ],
    );
  }

  Widget _divider(AppPalette p) => Divider(height: 1, color: p.border);
}

/// การ์ดห่อรายการเมนู — palette-aware (สลับสว่าง/มืดตามธีม)
class _MenuCard extends StatelessWidget {
  final List<Widget> children;
  const _MenuCard({required this.children});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: p.card,
        borderRadius: BorderRadius.circular(AppSpacing.rMd),
        border: Border.all(color: p.border, width: 1),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(children: children),
      ),
    );
  }
}

/// ปุ่มออกจากระบบ — สไตล์ danger (พื้นแดงอ่อน ตัวอักษร/ไอคอนสีแดง)
class _LogoutButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _LogoutButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.dangerBg,
      borderRadius: BorderRadius.circular(AppSpacing.rMd),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.rMd),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const HugeIcon(
                  icon: HugeIcons.strokeRoundedLogout01,
                  size: 20,
                  color: AppColors.dangerFg),
              const SizedBox(width: 8),
              Text(label,
                  style: AppType.bodyStrong.copyWith(color: AppColors.dangerFg)),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavRow extends StatelessWidget {
  final AppIconData icon;
  final String label;
  final VoidCallback? onTap;
  const _NavRow({required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      leading: HugeIcon(icon: icon, color: AppColors.primary, size: 22),
      title: Text(label,
          style: AppType.bodyStrong.copyWith(color: p.textDark)),
      trailing: HugeIcon(
          icon: HugeIcons.strokeRoundedArrowRight01, color: p.textSubtle),
      onTap: onTap ?? () {},
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final AppIconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _ToggleRow(
      {required this.icon,
      required this.label,
      required this.value,
      required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      leading: HugeIcon(icon: icon, color: AppColors.primary, size: 22),
      title: Text(label,
          style: AppType.bodyStrong.copyWith(color: p.textDark)),
      trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppColors.primary),
    );
  }
}

class _SegmentRow extends StatelessWidget {
  final AppIconData icon;
  final String label;
  final bool isThai;
  final ValueChanged<bool> onChanged;
  const _SegmentRow(
      {required this.icon,
      required this.label,
      required this.isThai,
      required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      leading: HugeIcon(icon: icon, color: AppColors.primary, size: 22),
      title: Text(label,
          style: AppType.bodyStrong.copyWith(color: p.textDark)),
      trailing: Container(
        decoration: BoxDecoration(
            color: p.background,
            borderRadius: BorderRadius.circular(AppSpacing.rPill)),
        padding: const EdgeInsets.all(3),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _seg(context, 'ไทย', isThai, () => onChanged(true)),
            _seg(context, 'EN', !isThai, () => onChanged(false)),
          ],
        ),
      ),
    );
  }

  Widget _seg(BuildContext context, String t, bool on, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
            color: on ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(AppSpacing.rPill)),
        child: Text(t,
            style: AppType.tiny.copyWith(
                color: on ? Colors.white : context.palette.textMedium,
                fontWeight: FontWeight.w600)),
      ),
    );
  }
}
