import 'package:flutter/material.dart';

/// Brand palette (educational blue).
abstract final class AppColors {
  static const navy = Color(0xFF0B1F4D);
  static const blue = Color(0xFF1D5FD1);
  static const sky = Color(0xFF0EA5E9);
  static const bg = Color(0xFFF2F7FF);
  static const mute = Color(0xFF4B5F86);
  static const border = Color(0xFFBCD3F7);
  static const white = Colors.white;
  static const whatsapp = Color(0xFF25D366);

  static const shadow = Color(0x291D5FD1);
  static const glow = Color(0x661D5FD1);

  static const brandGradient = LinearGradient(
    colors: [blue, sky],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
