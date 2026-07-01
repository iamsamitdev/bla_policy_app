import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/icons/app_icons.dart';
import '../../../../core/storage/secure_storage.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

/// หน้าตั้งค่า PIN 6 หลัก
class PinSetupPage extends ConsumerStatefulWidget {
  const PinSetupPage({super.key});

  @override
  ConsumerState<PinSetupPage> createState() => _PinSetupPageState();
}

class _PinSetupPageState extends ConsumerState<PinSetupPage> {
  String _pin = '';
  String? _confirmPin;
  bool _isConfirming = false;

  void _onNumberTap(String number) {
    if (_pin.length >= 6) return;
    setState(() {
      _pin += number;
      if (_pin.length == 6) {
        if (!_isConfirming) {
          // เข้าโหมดยืนยัน PIN
          _isConfirming = true;
          _confirmPin = _pin;
          _pin = '';
        } else {
          // ตรวจสอบ PIN ตรงกันหรือไม่
          _verifyAndSave();
        }
      }
    });
  }

  void _onBackspace() {
    if (_pin.isEmpty) return;
    setState(() {
      _pin = _pin.substring(0, _pin.length - 1);
    });
  }

  Future<void> _verifyAndSave() async {
    if (_pin != _confirmPin) {
      // PIN ไม่ตรงกัน
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('PIN ไม่ตรงกัน กรุณาลองใหม่')),
      );
      setState(() {
        _pin = '';
        _confirmPin = null;
        _isConfirming = false;
      });
      return;
    }

    // บันทึก PIN
    await ref.read(secureStorageProvider).savePin(_pin);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('ตั้งค่า PIN สำเร็จ')),
    );
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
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
                  _isConfirming ? 'ยืนยัน PIN' : 'ใส่รหัส PIN',
                  style: AppType.h2,
                ),
                const SizedBox(height: 8),
                Text(
                  _isConfirming
                      ? 'กรอก PIN อีกครั้งเพื่อยืนยัน'
                      : 'ใส่รหัส PIN 6 หลักเพื่อเข้าสู่ระบบ',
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
                            ? AppColors.primary
                            : AppColors.border,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'PIN ทดสอบ: 123456',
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

/// PIN Keyboard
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
