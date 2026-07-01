import 'package:flutter/material.dart';

import 'app_colors.dart';

/// โทเคนสีเชิงความหมาย (semantic) ที่เปลี่ยนตามธีม (สว่าง/มืด)
///
/// ใช้ ThemeExtension ซึ่งเป็นวิธีมาตรฐานของ Flutter ในการเพิ่มชุดสี custom
/// ให้กับ ThemeData แล้วให้มันสลับค่าตาม ThemeMode อัตโนมัติ
/// เรียกใช้ผ่าน `context.palette.card` เป็นต้น
///
/// หมายเหตุ (การ migrate เป็น Dark Mode): หน้าจอเดิมส่วนใหญ่ยังอ้าง const AppColors
/// โดยตรง จึงยังคงเป็นโทนสว่าง — ทยอยเปลี่ยนมาใช้ context.palette ทีละหน้าได้
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  final Color background;
  final Color card;
  final Color border;
  final Color textDark;
  final Color textMedium;
  final Color textSubtle;
  final Color fieldFill;

  const AppPalette({
    required this.background,
    required this.card,
    required this.border,
    required this.textDark,
    required this.textMedium,
    required this.textSubtle,
    required this.fieldFill,
  });

  /// โทนสว่าง — ตรงกับค่าเดิมใน AppColors (คงหน้าตาเดิมทุกประการ)
  static const AppPalette light = AppPalette(
    background: AppColors.background,
    card: AppColors.card,
    border: AppColors.border,
    textDark: AppColors.textDark,
    textMedium: AppColors.textMedium,
    textSubtle: AppColors.textSubtle,
    fieldFill: AppColors.card,
  );

  /// โทนมืด — ปรับให้คู่สีอ่านง่าย ยังคงกลิ่นแบรนด์น้ำเงิน
  static const AppPalette dark = AppPalette(
    background: Color(0xFF0E1726),
    card: Color(0xFF16213A),
    border: Color(0xFF27364F),
    textDark: Color(0xFFEAF0FA),
    textMedium: Color(0xFFAEBBD3),
    textSubtle: Color(0xFF7C8CA8),
    fieldFill: Color(0xFF1B2942),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? card,
    Color? border,
    Color? textDark,
    Color? textMedium,
    Color? textSubtle,
    Color? fieldFill,
  }) {
    return AppPalette(
      background: background ?? this.background,
      card: card ?? this.card,
      border: border ?? this.border,
      textDark: textDark ?? this.textDark,
      textMedium: textMedium ?? this.textMedium,
      textSubtle: textSubtle ?? this.textSubtle,
      fieldFill: fieldFill ?? this.fieldFill,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      card: Color.lerp(card, other.card, t)!,
      border: Color.lerp(border, other.border, t)!,
      textDark: Color.lerp(textDark, other.textDark, t)!,
      textMedium: Color.lerp(textMedium, other.textMedium, t)!,
      textSubtle: Color.lerp(textSubtle, other.textSubtle, t)!,
      fieldFill: Color.lerp(fieldFill, other.fieldFill, t)!,
    );
  }
}

/// ช่วยเรียกใช้สั้น ๆ: `context.palette.card`
extension AppPaletteX on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
}
