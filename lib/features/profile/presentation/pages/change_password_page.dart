import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/icons/app_icons.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/gradient_header.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';

/// หน้าเปลี่ยนรหัสผ่าน — Day 3 Stage 3
/// ตรวจฝั่งแอป (รหัสใหม่ตรงกัน/ยาวพอ) → POST /auth/change-password (ตรวจรหัสเดิมฝั่ง server)
class ChangePasswordPage extends ConsumerStatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  ConsumerState<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends ConsumerState<ChangePasswordPage> {
  final _current = TextEditingController();
  final _next = TextEditingController();
  final _confirm = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _toast(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  Future<void> _submit() async {
    final l = context.l10n;
    if (_next.text.length < 4) {
      _toast(l.passwordTooShort);
      return;
    }
    if (_next.text != _confirm.text) {
      _toast(l.passwordMismatch);
      return;
    }
    setState(() => _submitting = true);
    try {
      await ref.read(authControllerProvider.notifier).changePassword(
            currentPassword: _current.text,
            newPassword: _next.text,
          );
      if (!mounted) return;
      _toast(l.passwordChanged);
      context.pop();
    } catch (e) {
      if (!mounted) return;
      setState(() => _submitting = false);
      _toast('$e'); // เช่น "รหัสผ่านเดิมไม่ถูกต้อง" จาก server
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
            title: l.changePassword,
            subtitle: l.changePasswordSubtitle,
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 22, 20, 28 + bottomInset),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  label: l.currentPassword,
                  icon: HugeIcons.strokeRoundedSquareLock01,
                  obscure: true,
                  controller: _current,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: l.newPassword,
                  icon: HugeIcons.strokeRoundedSquareLock01,
                  obscure: true,
                  controller: _next,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: l.confirmPassword,
                  icon: HugeIcons.strokeRoundedSquareLock01,
                  obscure: true,
                  controller: _confirm,
                ),
                const SizedBox(height: 24),
                AppButton.primary(
                  label: _submitting ? l.saving : l.changePassword,
                  icon: HugeIcons.strokeRoundedSecurityCheck,
                  onPressed: _submitting ? null : _submit,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
