import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/gradient_header.dart';
import '../../../../core/widgets/section_label.dart';

/// หน้าโปรไฟล์ — ข้อมูลผู้ใช้ + เมนูบัญชี + การตั้งค่า
/// Day 1: UI static + toggle เป็น local state — Day 3 จะต่อ Secure Storage / โหมดมืดจริง
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _noti = true;
  bool _dark = false;
  bool _thai = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GradientHeader(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white24,
                child: Icon(Icons.person, size: 32, color: Colors.white),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('คุณสมชาย ใจดี',
                        style: AppType.h2.copyWith(color: Colors.white)),
                    Text('ตัวแทน BLA · รหัส agent',
                        style:
                            AppType.caption.copyWith(color: Colors.white70)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.rPill)),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.verified,
                            size: 13, color: Colors.white),
                        const SizedBox(width: 4),
                        Text('ยืนยันตัวตนแล้ว',
                            style:
                                AppType.tiny.copyWith(color: Colors.white)),
                      ]),
                    ),
                  ],
                ),
              ),
              const CircleHeaderButton(icon: Icons.edit_outlined),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            children: [
              const SectionLabel('บัญชีของฉัน'),
              _MenuGroup(items: [
                _MenuItem(Icons.person_outline, 'ข้อมูลส่วนตัว'),
                _MenuItem(Icons.shield_outlined, 'กรมธรรม์ของฉัน'),
                _MenuItem(Icons.history, 'ประวัติการชำระ'),
              ]),
              const SectionLabel('การตั้งค่า'),
              AppCard(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  children: [
                    _ToggleRow(
                        icon: Icons.notifications_none,
                        label: 'การแจ้งเตือน',
                        value: _noti,
                        onChanged: (v) => setState(() => _noti = v)),
                    const Divider(height: 1),
                    _NavRow(icon: Icons.lock_outline, label: 'ความปลอดภัย'),
                    const Divider(height: 1),
                    _SegmentRow(
                        icon: Icons.language,
                        label: 'ภาษา',
                        isThai: _thai,
                        onChanged: (v) => setState(() => _thai = v)),
                    const Divider(height: 1),
                    _ToggleRow(
                        icon: Icons.dark_mode_outlined,
                        label: 'โหมดมืด',
                        value: _dark,
                        onChanged: (v) => setState(() => _dark = v)),
                  ],
                ),
              ),
              const SectionLabel('ช่วยเหลือ'),
              _MenuGroup(items: [
                _MenuItem(Icons.headset_mic_outlined, 'ติดต่อตัวแทน'),
              ]),
            ],
          ),
        ),
      ],
    );
  }
}

class _MenuGroup extends StatelessWidget {
  final List<_MenuItem> items;
  const _MenuGroup({required this.items});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            _NavRow(icon: items[i].icon, label: items[i].label),
            if (i != items.length - 1) const Divider(height: 1),
          ],
        ],
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String label;
  const _MenuItem(this.icon, this.label);
}

class _NavRow extends StatelessWidget {
  final IconData icon;
  final String label;
  const _NavRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      leading: Icon(icon, color: AppColors.primary, size: 22),
      title: Text(label, style: AppType.bodyStrong),
      trailing:
          const Icon(Icons.chevron_right, color: AppColors.textSubtle),
      onTap: () {},
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final IconData icon;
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
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      leading: Icon(icon, color: AppColors.primary, size: 22),
      title: Text(label, style: AppType.bodyStrong),
      trailing: Switch(
          value: value, onChanged: onChanged, activeColor: AppColors.primary),
    );
  }
}

class _SegmentRow extends StatelessWidget {
  final IconData icon;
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
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      leading: Icon(icon, color: AppColors.primary, size: 22),
      title: Text(label, style: AppType.bodyStrong),
      trailing: Container(
        decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(AppSpacing.rPill)),
        padding: const EdgeInsets.all(3),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _seg('ไทย', isThai, () => onChanged(true)),
            _seg('EN', !isThai, () => onChanged(false)),
          ],
        ),
      ),
    );
  }

  Widget _seg(String t, bool on, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
            color: on ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(AppSpacing.rPill)),
        child: Text(t,
            style: AppType.tiny.copyWith(
                color: on ? Colors.white : AppColors.textMedium,
                fontWeight: FontWeight.w600)),
      ),
    );
  }
}
