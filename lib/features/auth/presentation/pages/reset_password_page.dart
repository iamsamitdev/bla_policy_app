import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/icons/app_icons.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/gradient_header.dart';
import '../../../../core/widgets/info_hint.dart';
import '../../data/auth_repository.dart';

/// หน้าตั้งรหัสผ่านใหม่ — Day 3: ต่อ API จริง (POST /auth/reset-password)
/// รับ [email] มาจากหน้าลืมรหัสผ่าน (จำลองว่ามาจากลิงก์ในอีเมล)
class ResetPasswordPage extends ConsumerStatefulWidget {
  final String email;
  const ResetPasswordPage({super.key, required this.email});

  @override
  ConsumerState<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends ConsumerState<ResetPasswordPage> {
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _toast(String msg) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(msg)));

  Future<void> _submit() async {
    final l = context.l10n;
    if (_password.text.length < 8) {
      _toast(l.passwordMin8Required);
      return;
    }
    if (_password.text != _confirm.text) {
      _toast(l.passwordConfirmMismatch);
      return;
    }
    setState(() => _submitting = true);
    try {
      final message = await ref.read(authRepositoryProvider).resetPassword(
            email: widget.email,
            password: _password.text,
          );
      if (!mounted) return;
      _toast(message);
      // กลับไปหน้า Login เพื่อเข้าสู่ระบบด้วยรหัสผ่านใหม่
      Navigator.of(context).popUntil((route) => route.isFirst);
    } catch (e) {
      if (!mounted) return;
      setState(() => _submitting = false);
      _toast('$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          GradientHeader(
            showBack: true,
            title: l.resetPasswordTitle,
            subtitle: l.resetPasswordSubtitle,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const HugeIcon(
                        icon: HugeIcons.strokeRoundedSecurityCheck,
                        size: 34,
                        color: AppColors.primary),
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: Text(l.forAccountEmail(widget.email),
                      style: AppType.caption
                          .copyWith(color: AppColors.textSubtle)),
                ),
                const SizedBox(height: 16),
                AppTextField(
                    label: l.newPasswordLabel,
                    hint: l.passwordHintMin8,
                    icon: HugeIcons.strokeRoundedSquareLock01,
                    obscure: true,
                    controller: _password),
                const SizedBox(height: 14),
                AppTextField(
                    label: l.confirmNewPasswordLabel,
                    hint: l.confirmPasswordHint,
                    icon: HugeIcons.strokeRoundedSquareLock01,
                    obscure: true,
                    controller: _confirm),
                const SizedBox(height: 12),
                InfoHint(l.passwordHintHelper),
                const SizedBox(height: 18),
                AppButton.primary(
                  label: _submitting ? l.saving : l.resetPasswordTitle,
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
