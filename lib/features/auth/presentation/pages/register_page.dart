import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/icons/app_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/gradient_header.dart';
import '../../data/auth_repository.dart';

/// หน้าสมัครสมาชิก — Day 3: ต่อ API จริง (POST /auth/register)
/// สมัครสำเร็จแล้วกลับไปหน้า Login เพื่อเข้าสู่ระบบด้วยบัญชีใหม่
class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  bool _accept = false;
  bool _submitting = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _toast(String msg) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(msg)));

  Future<void> _submit() async {
    // ตรวจข้อมูลเบื้องต้นฝั่งแอปก่อนยิง API
    if (_name.text.trim().isEmpty ||
        _email.text.trim().isEmpty ||
        _password.text.isEmpty) {
      _toast('กรุณากรอกชื่อ อีเมล และรหัสผ่านให้ครบ');
      return;
    }
    if (_password.text.length < 8) {
      _toast('รหัสผ่านต้องมีอย่างน้อย 8 ตัวอักษร');
      return;
    }
    if (_password.text != _confirm.text) {
      _toast('รหัสผ่านและการยืนยันไม่ตรงกัน');
      return;
    }

    setState(() => _submitting = true);
    try {
      await ref.read(authRepositoryProvider).register(
            name: _name.text.trim(),
            email: _email.text.trim(),
            phone: _phone.text.trim(),
            password: _password.text,
          );
      if (!mounted) return;
      Navigator.of(context).pop(); // กลับไปหน้า Login
      _toast('สมัครสมาชิกสำเร็จ เข้าสู่ระบบได้เลย');
    } catch (e) {
      if (!mounted) return;
      setState(() => _submitting = false);
      _toast('$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          const GradientHeader(
            showBack: true,
            title: 'สมัครสมาชิก',
            subtitle: 'กรอกข้อมูลเพื่อเปิดบัญชีใหม่',
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 28 + bottomInset),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                    label: 'ชื่อ-นามสกุล',
                    hint: 'เช่น สมชาย ใจดี',
                    icon: HugeIcons.strokeRoundedUser,
                    controller: _name),
                const SizedBox(height: 14),
                AppTextField(
                    label: 'อีเมล',
                    hint: 'you@example.com',
                    icon: HugeIcons.strokeRoundedMail01,
                    keyboardType: TextInputType.emailAddress,
                    controller: _email),
                const SizedBox(height: 14),
                AppTextField(
                    label: 'เบอร์โทรศัพท์',
                    hint: '08X-XXX-XXXX',
                    icon: HugeIcons.strokeRoundedCall,
                    keyboardType: TextInputType.phone,
                    controller: _phone),
                const SizedBox(height: 14),
                AppTextField(
                    label: 'รหัสผ่าน',
                    hint: 'อย่างน้อย 8 ตัวอักษร',
                    icon: HugeIcons.strokeRoundedSquareLock01,
                    obscure: true,
                    controller: _password),
                const SizedBox(height: 14),
                AppTextField(
                    label: 'ยืนยันรหัสผ่าน',
                    hint: 'พิมพ์รหัสผ่านอีกครั้ง',
                    icon: HugeIcons.strokeRoundedSquareLock01,
                    obscure: true,
                    controller: _confirm),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Checkbox(
                      value: _accept,
                      onChanged: (v) => setState(() => _accept = v ?? false),
                      activeColor: AppColors.primary,
                    ),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          style: AppType.caption,
                          children: const [
                            TextSpan(text: 'ฉันยอมรับ '),
                            TextSpan(
                              text: 'ข้อกำหนดและนโยบายความเป็นส่วนตัว',
                              style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                AppButton.primary(
                  label: _submitting ? 'กำลังสมัคร...' : 'สร้างบัญชี',
                  icon: HugeIcons.strokeRoundedUserAdd01,
                  onPressed: (_accept && !_submitting) ? _submit : null,
                ),
                const SizedBox(height: 16),
                AppButton.social(
                    label: 'ดำเนินการต่อด้วย Google',
                    icon: HugeIcons.strokeRoundedGoogle,
                    color: const Color(0xFF4285F4),
                    onPressed: () {}),
                const SizedBox(height: 12),
                AppButton.social(
                    label: 'ดำเนินการต่อด้วย LINE',
                    icon: HugeIcons.strokeRoundedBubbleChat,
                    color: const Color(0xFF06C755),
                    onPressed: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
