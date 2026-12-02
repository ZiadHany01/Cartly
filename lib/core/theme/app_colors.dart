import 'package:flutter/material.dart';

abstract final class AppColors {
  static const background = Color(0xff0F1115);
  static const surface = Color(0xFF181B22);
  static const border = Color(0x14FFFFFF);
  static const textPrimary = Color(0xFFF8FAFC);
  static const textSecondary = Color(0xFF94A3B8);
  static const gold = Color(0xFFFACC15);
  static const amber = Color(0xFFF59E0B);
  static const goldBorder = Color(0xFF5D5130);

  static const goldGradient = LinearGradient(colors: [gold, amber]);
}
