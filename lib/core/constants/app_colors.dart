import 'package:flutter/material.dart';

class AppColors {
  // Primary Web3 Colors
  static const Color primaryPurple = Color(0xFF6C5CE7);
  static const Color primaryBlue = Color(0xFF0984E3);
  static const Color accentCyan = Color(0xFF00CEC9);
  static const Color accentPink = Color(0xFFFD79A8);
  
  // Background Colors
  static const Color backgroundDark = Color(0xFF0A0E27);
  static const Color backgroundCard = Color(0xFF151A30);
  static const Color backgroundLight = Color(0xFF1E2440);
  
  // Text Colors
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textGrey = Color(0xFFB2B9D9);
  static const Color textDark = Color(0xFF8892B2);
  
  // Status Colors
  static const Color profitGreen = Color(0xFF00D9A0);
  static const Color lossRed = Color(0xFFFF6B93);
  static const Color warningYellow = Color(0xFFFDCB6E);
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryPurple, primaryBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    colors: [backgroundCard, backgroundLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    colors: [accentCyan, primaryBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Chart Colors
  static const Color chartLineGreen = Color(0xFF00E676);
  static const Color chartLineRed = Color(0xFFFF5252);
  static const Color chartGridColor = Color(0xFF2A2F48);
}