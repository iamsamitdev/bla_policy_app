import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/icons/app_icons.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/storage/secure_storage.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../controllers/auth_controller.dart';

/// หน้า login ด้วย PIN 6 หลัก
class PinLoginPage extends ConsumerStatefulWidget {
  const PinLoginPage({super.key});

  @override
  ConsumerState<PinLoginPage> createState() => _PinLoginPageState();
}

class _PinLoginPageState extends ConsumerState<PinLoginPage> {
  String _pin = '';
  bool _isError = false;

  void _onNumberTap(String number) {
    if (_pin.length >= 6) return;
    setState(() {
      _pin += number;
      _isError = false;
      if (_pin.length == 6) {
        _verifyPin();
      }
    });
  }

  void _onBackspace() {
    if (_pin.isEmpty) return;
    setState(() {
      _pin = _pin.substring(0, _pin.length - 1);
      _isError = false;
    });
  }

  Future<void> _verifyPin() async {
    final storage = ref.read(secureStorageProvider);
    final isValid = await storage.verifyPin(_pin);

    if (!mounted) return;

    if (isValid) {
      // PIN ถูกต้อง → ดึง credentials และ login
      final credentials = await storage.getBiometricCredentials();
      if (credentials != null) {
        ref.read(authControllerProvider.notifier).login(
              credentials.username,
              credentials.password,
            );
      }
    } else {
      // PIN ผิด
      setState(() {
        _isError = true;
        _pin = '';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.incorrectPin)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height -
                MediaQuery.of(context).padding.top -
                MediaQuery.of(context).padding.bottom,
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                // Icon
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const HugeIcon(
                    icon: HugeIcons.strokeRoundedFingerPrintScan,
                    size: 50,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  l.enterPinTitle,
                  style: AppType.h2,
                ),
                const SizedBox(height: 8),
                Text(
                  l.enterPinSubtitle,
                  style: AppType.body.copyWith(color: AppColors.textSubtle),
                ),
                const SizedBox(height: 32),
                // PIN Dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    6,
                    (index) => Container(
                      width: 16,
                      height: 16,
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: index < _pin.length
                            ? (_isError ? Colors.red : AppColors.primary)
                            : AppColors.border,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l.testPinInfo,
                  style: AppType.caption.copyWith(color: AppColors.textSubtle),
                ),
                const Spacer(),
                // PIN Pad
                _PinPad(
                  onNumberTap: _onNumberTap,
                  onBackspace: _onBackspace,
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// PIN Keyboard (เหมือนกับ PinSetupPage)
class _PinPad extends StatelessWidget {
  final void Function(String) onNumberTap;
  final VoidCallback onBackspace;

  const _PinPad({
    required this.onNumberTap,
    required this.onBackspace,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        children: [
          _buildRow(['1', '2', '3']),
          const SizedBox(height: 20),
          _buildRow(['4', '5', '6']),
          const SizedBox(height: 20),
          _buildRow(['7', '8', '9']),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(width: 70, height: 70), // Spacer
              _buildButton('0'),
              SizedBox(
                width: 70,
                height: 70,
                child: IconButton(
                  icon: const Icon(Icons.backspace_outlined),
                  onPressed: onBackspace,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRow(List<String> numbers) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: numbers.map(_buildButton).toList(),
    );
  }

  Widget _buildButton(String number) {
    return SizedBox(
      width: 70,
      height: 70,
      child: TextButton(
        onPressed: () => onNumberTap(number),
        style: TextButton.styleFrom(
          backgroundColor: AppColors.card,
          shape: const CircleBorder(),
        ),
        child: Text(
          number,
          style: AppType.h2.copyWith(fontSize: 24),
        ),
      ),
    );
  }
}
