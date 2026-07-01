import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/icons/app_icons.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/gradient_header.dart';
import '../../data/auth_repository.dart';
import 'reset_password_page.dart';

/// หน้าลืมรหัสผ่าน — Day 3: ต่อ API จริง (POST /auth/forgot-password)
/// เมื่อสำเร็จ จำลองว่าผู้ใช้กดลิงก์ในอีเมล → ไปหน้าตั้งรหัสผ่านใหม่ (ส่ง email ต่อไป)
class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _email = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _toast(String msg) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(msg)));

  Future<void> _submit() async {
    final email = _email.text.trim();
    if (email.isEmpty) {
      _toast(context.l10n.pleaseEnterEmail);
      return;
    }
    setState(() => _submitting = true);
    try {
      final message = await ref.read(authRepositoryProvider).forgotPassword(email);
      if (!mounted) return;
      setState(() => _submitting = false);
      _toast(message);
      // จำลองว่าผู้ใช้กดลิงก์รีเซ็ตในอีเมล → ไปหน้าตั้งรหัสผ่านใหม่
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => ResetPasswordPage(email: email)),
      );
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
            title: l.forgotPasswordTitle,
            subtitle: l.forgotPasswordSubtitle,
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
                        icon: HugeIcons.strokeRoundedLockKey,
                        size: 34,
                        color: AppColors.primary),
                  ),
                ),
                const SizedBox(height: 28),
                AppTextField(
                    label: l.emailLabel,
                    hint: l.emailHint,
                    icon: HugeIcons.strokeRoundedMail01,
                    keyboardType: TextInputType.emailAddress,
                    controller: _email),
                const SizedBox(height: 18),
                AppButton.primary(
                  label: _submitting ? l.sending : l.sendResetLink,
                  icon: HugeIcons.strokeRoundedMail01,
                  onPressed: _submitting ? null : _submit,
                ),
                const SizedBox(height: 8),
                Center(
                  child: TextButton.icon(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const HugeIcon(
                        icon: HugeIcons.strokeRoundedArrowLeft01, size: 18),
                    label: Text(l.backToSignIn),
                    style: TextButton.styleFrom(
                        foregroundColor: AppColors.textMedium),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
