import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/icons/app_icons.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/storage/secure_storage.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/info_hint.dart';
import '../controllers/auth_controller.dart';
import '../controllers/biometric_controller.dart';

/// หน้าเข้าสู่ระบบ
/// Day 3: ต่อ Reactive Auth จริง — login ผ่าน API, เก็บ token ใน Secure Storage,
/// แล้ว Route Guard เด้งเข้าแอปเองอัตโนมัติ (ไม่ต้อง navigate เอง)
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _user = TextEditingController(text: 'customer');
  final _pass = TextEditingController(text: '1234');
  bool? _hasSavedCredentials;

  @override
  void initState() {
    super.initState();
    _checkSavedCredentials();
  }

  Future<void> _checkSavedCredentials() async {
    final hasCreds = await ref.read(secureStorageProvider).hasBiometricCredentials();
    if (mounted) {
      setState(() {
        _hasSavedCredentials = hasCreds;
      });
    }
  }

  @override
  void dispose() {
    _user.dispose();
    _pass.dispose();
    super.dispose();
  }

  void _login() {
    // จำ credentials อัตโนมัติ
    ref.read(authControllerProvider.notifier).login(
      _user.text.trim(),
      _pass.text,
      rememberForBiometric: true,
    );
  }

  void _notSupported() {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.demoUsernameOnly)));
  }

  /// ยืนยันตัวตนด้วย Biometric แล้วเข้าสู่ระบบ
  Future<void> _biometricLogin() async {
    final ok = await ref.read(biometricControllerProvider.notifier).authenticate();
    if (!mounted) return;
    
    if (ok) {
      final storage = ref.read(secureStorageProvider);
      final credentials = await storage.getBiometricCredentials();
      
      if (credentials != null) {
        ref.read(authControllerProvider.notifier).login(
          credentials.username, 
          credentials.password,
          rememberForBiometric: true,
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.biometricAuthFailed)));
    }
  }

  /// เปิดหน้า PIN login
  void _pinLogin() {
    context.push('/pin-login');
  }

  /// กลับไปใช้ฟอร์ม login ธรรมดา
  void _usePasswordLogin() {
    setState(() {
      _hasSavedCredentials = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final authState = ref.watch(authControllerProvider);
    final loading = authState.isLoading;
    final hasError = authState.hasError && !authState.isLoading;

    // รอ check credentials เสร็จก่อน
    if (_hasSavedCredentials == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          // หัว gradient + โลโก้
          Container(
            decoration: const BoxDecoration(
              gradient: AppColors.headerGradient,
              borderRadius:
                  BorderRadius.vertical(bottom: Radius.circular(AppSpacing.rLg)),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
                child: Column(
                  children: [
                    const AppLogo(size: 76),
                    const SizedBox(height: 14),
                    Text(
                      l.loginSubtitle,
                      textAlign: TextAlign.center,
                      style: AppType.body.copyWith(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: _hasSavedCredentials == true
                ? _buildQuickLoginOptions(l)
                : _buildPasswordLoginForm(l, loading, hasError, authState),
          ),
        ],
      ),
    );
  }

  /// UI สำหรับผู้ใช้ที่มี credentials บันทึกไว้ (หลัง logout)
  Widget _buildQuickLoginOptions(AppLocalizations l) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.quickSignInTitle,
          style: AppType.h2,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),
        AppButton.primary(
          label: l.scanFingerprint,
          icon: HugeIcons.strokeRoundedFingerPrint,
          onPressed: _biometricLogin,
        ),
        const SizedBox(height: 16),
        AppButton.secondary(
          label: l.usePin,
          icon: HugeIcons.strokeRoundedFingerPrintScan,
          onPressed: _pinLogin,
        ),
        const SizedBox(height: 32),
        Center(
          child: TextButton(
            onPressed: _usePasswordLogin,
            child: Text(
              l.signInWithPassword,
              style: AppType.bodyStrong.copyWith(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }

  /// UI สำหรับ login ครั้งแรก (แสดงฟอร์ม)
  Widget _buildPasswordLoginForm(
    AppLocalizations l,
    bool loading,
    bool hasError,
    AsyncValue<dynamic> authState,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          label: l.usernameLabel,
          hint: 'customer',
          icon: HugeIcons.strokeRoundedUser,
          controller: _user,
        ),
        const SizedBox(height: 14),
        AppTextField(
          label: l.passwordLabel,
          hint: '••••',
          icon: HugeIcons.strokeRoundedSquareLock01,
          obscure: true,
          controller: _pass,
        ),
        const SizedBox(height: 12),
        InfoHint(l.testAccountInfo),
        if (hasError) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              border: Border.all(color: Colors.red.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(Icons.error_outline,
                    size: 20, color: Colors.red.shade700),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '${authState.error}',
                    style: AppType.body.copyWith(
                      color: Colors.red.shade700,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 18),
        AppButton.primary(
          label: loading ? l.signingIn : l.signIn,
          icon: HugeIcons.strokeRoundedLogin03,
          onPressed: loading ? null : _login,
        ),
        const SizedBox(height: 12),
        Center(
          child: TextButton(
            onPressed: () => context.push('/forgot-password'),
            child: Text(l.forgotPasswordLink,
                style: AppType.bodyStrong
                    .copyWith(color: AppColors.primary)),
          ),
        ),
        _OrDivider(label: l.orContinueWith),
        const SizedBox(height: 16),
        AppButton.social(
          label: l.continueWithGoogle,
          icon: HugeIcons.strokeRoundedGoogle,
          color: const Color(0xFF4285F4),
          onPressed: _notSupported,
        ),
        const SizedBox(height: 12),
        AppButton.social(
          label: l.continueWithLine,
          icon: HugeIcons.strokeRoundedBubbleChat,
          color: const Color(0xFF06C755),
          onPressed: _notSupported,
        ),
        _OrDivider(label: l.noAccountYet),
        const SizedBox(height: 16),
        AppButton.secondary(
          label: l.signUp,
          icon: HugeIcons.strokeRoundedUserAdd01,
          onPressed: () => context.push('/register'),
        ),
        const SizedBox(height: 20),
        Center(
          child: Text(l.appFooter, style: AppType.caption),
        ),
      ],
    );
  }
}

/// เส้นคั่นพร้อมข้อความตรงกลาง (— หรือ —)
class _OrDivider extends StatelessWidget {
  final String label;
  const _OrDivider({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Row(
        children: [
          const Expanded(child: Divider()),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(label, style: AppType.caption),
          ),
          const Expanded(child: Divider()),
        ],
      ),
    );
  }
}
