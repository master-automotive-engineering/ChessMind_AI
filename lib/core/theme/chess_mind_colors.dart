import 'package:flutter/material.dart';

/// ChessMind AI Color Palette
/// Inspired by chess pieces and boards with modern aesthetics
class ChessMindColors {
  ChessMindColors._();

  // Primary Colors - Chess inspired
  static const Color primaryDark = Color(0xFF1a1a2e);
  static const Color primaryLight = Color(0xFF16213e);
  static const Color accentGold = Color(0xFFd4af37);
  static const Color accentGoldLight = Color(0xFFf4cf57);
  
  // Board Colors
  static const Color boardLight = Color(0xFFf0d9b5);
  static const Color boardDark = Color(0xFFb58863);
  static const Color boardHighlight = Color(0x66ffff00);
  static const Color boardMoveHint = Color(0x4000ff00);
  
  // Piece Colors
  static const Color pieceWhite = Color(0xFFffffff);
  static const Color pieceBlack = Color(0xFF1a1a1a);
  
  // Semantic Colors
  static const Color success = Color(0xFF4caf50);
  static const Color error = Color(0xFFef5350);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196f3);
  
  // Analysis Colors
  static const Color excellent = Color(0xFF4caf50);
  static const Color good = Color(0xFF8bc34a);
  static const Color interesting = Color(0xFFffc107);
  static const Color dubious = Color(0xFFFF9800);
  static const Color mistake = Color(0xFFf44336);
  static const Color blunder = Color(0xFF9c27b0);
  
  // Glassmorphism
  static const Color glassWhite = Color(0x1Affffff);
  static const Color glassBlack = Color(0x1A000000);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryDark, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient goldGradient = LinearGradient(
    colors: [accentGold, accentGoldLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient boardGradient = LinearGradient(
    colors: [boardLight, Color(0xFFe8c896)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Text Colors
  static const Color textPrimary = Color(0xFFffffff);
  static const Color textSecondary = Color(0xFFb0b0b0);
  static const Color textMuted = Color(0xFF6e6e6e);
  
  // Surface Colors
  static const Color surfaceDark = Color(0xFF0f0f1a);
  static const Color surfaceCard = Color(0xFF1e1e2e);
  static const Color surfaceElevated = Color(0xFF2a2a3e);
}
