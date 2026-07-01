import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/icons/app_icons.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/gradient_header.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';

/// หน้าแก้ไขข้อมูลส่วนตัว — Day 3 Stage 3
/// แก้ไขชื่อ/เบอร์โทร → PUT /auth/me → อัปเดต AuthController (state ทั้งแอปเปลี่ยนตาม)
class EditProfilePage extends ConsumerStatefulWidget {
  const EditProfilePage({super.key});

  @override
  ConsumerState<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends ConsumerState<EditProfilePage> {
  late final TextEditingController _name;
  late final TextEditingController _phone;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    final user = ref.read(authControllerProvider).valueOrNull;
    _name = TextEditingController(text: user?.displayName ?? '');
    _phone = TextEditingController(text: user?.phone ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _toast(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  Future<void> _save() async {
    if (_name.text.trim().isEmpty) {
      _toast(context.l10n.nameRequired);
      return;
    }
    setState(() => _submitting = true);
    try {
      await ref.read(authControllerProvider.notifier).updateProfile(
            displayName: _name.text.trim(),
            phone: _phone.text.trim(),
          );
      if (!mounted) return;
      _toast(context.l10n.profileUpdated);
      context.pop();
    } catch (e) {
      if (!mounted) return;
      setState(() => _submitting = false);
      _toast('$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          GradientHeader(
            showBack: true,
            title: l.editProfileTitle,
            subtitle: l.editProfileSubtitle,
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 22, 20, 28 + bottomInset),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  label: l.fullName,
                  icon: HugeIcons.strokeRoundedUser,
                  controller: _name,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: l.phone,
                  hint: '08X-XXX-XXXX',
                  icon: HugeIcons.strokeRoundedCall,
                  keyboardType: TextInputType.phone,
                  controller: _phone,
                ),
                const SizedBox(height: 24),
                AppButton.primary(
                  label: _submitting ? l.saving : l.save,
                  icon: HugeIcons.strokeRoundedCheckmarkCircle02,
                  onPressed: _submitting ? null : _save,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
