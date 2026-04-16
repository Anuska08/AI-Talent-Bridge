import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF1D4ED8); // Blue
  static const Color secondaryColor = Color(0xFF9333EA); // Purple
  static const Color backgroundColor = Color(0xFFF1F5F9); // Light Grey Background
  static const Color accentColor = Color(0xFF10B981); // Green
  static const Color cardBackgroundColor = Color(0xFFFFFFFF); // White

  static final TextStyle headerTextStyle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: primaryColor,
  );

  static final TextStyle subHeaderTextStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: Colors.black87,
  );

  static final TextStyle bodyTextStyle = TextStyle(
    fontSize: 16,
    color: Colors.black54,
  );

  static final ButtonStyle elevatedButtonStyle = ElevatedButton.styleFrom(
    foregroundColor: Colors.white, backgroundColor: primaryColor,
    padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(30),
    ),
    textStyle: const TextStyle(fontSize: 16),
  );
}
