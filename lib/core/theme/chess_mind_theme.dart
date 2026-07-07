import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chess_mind_colors.dart';

/// ChessMind AI Theme Configuration
/// Material 3 with chess-inspired aesthetics
class ChessMindTheme {
  ChessMindTheme._();

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: ChessMindColors.accentGold,
      scaffoldBackgroundColor: ChessMindColors.surfaceDark,
      colorScheme: const ColorScheme.dark(
        primary: ChessMindColors.accentGold,
        secondary: ChessMindColors.accentGoldLight,
        tertiary: ChessMindColors.info,
        error: ChessMindColors.error,
        surface: ChessMindColors.surfaceCard,
        onPrimary: ChessMindColors.primaryDark,
        onSecondary: ChessMindColors.primaryDark,
        onSurface: ChessMindColors.textPrimary,
        onError: ChessMindColors.textPrimary,
      ),
      textTheme: GoogleFonts.interTextTheme(
        Colors.white,
      ).copyWith(
        displayLarge: GoogleFonts.inter(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
        displayMedium: GoogleFonts.inter(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
        displaySmall: GoogleFonts.inter(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.25,
        ),
        headlineLarge: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        headlineSmall: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
        titleSmall: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.normal,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.normal,
        ),
        bodySmall: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.normal,
        ),
        labelLarge: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
        labelMedium: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: ChessMindColors.textPrimary,
        ),
        iconTheme: const IconThemeData(
          color: ChessMindColors.textPrimary,
        ),
      ),
      cardTheme: CardTheme(
        color: ChessMindColors.surfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: ChessMindColors.glassWhite.withOpacity(0.1),
            width: 1,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ChessMindColors.accentGold,
          foregroundColor: ChessMindColors.primaryDark,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ChessMindColors.accentGold,
          side: const BorderSide(color: ChessMindColors.accentGold, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ChessMindColors.surfaceElevated,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: ChessMindColors.glassWhite.withOpacity(0.1),
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: ChessMindColors.accentGold, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: ChessMindColors.error, width: 1),
        ),
        hintStyle: GoogleFonts.inter(
          color: ChessMindColors.textMuted,
          fontSize: 14,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: ChessMindColors.glassWhite,
        thickness: 1,
        space: 1,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: ChessMindColors.surfaceCard,
        selectedItemColor: ChessMindColors.accentGold,
        unselectedItemColor: ChessMindColors.textMuted,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: ChessMindColors.surfaceCard,
        selectedIndex: 0,
        selectedIconTheme: const IconThemeData(
          color: ChessMindColors.accentGold,
        ),
        unselectedIconTheme: const IconThemeData(
          color: ChessMindColors.textMuted,
        ),
        selectedLabelTextStyle: GoogleFonts.inter(
          color: ChessMindColors.accentGold,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelTextStyle: GoogleFonts.inter(
          color: ChessMindColors.textMuted,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: ChessMindColors.accentGold,
        foregroundColor: ChessMindColors.primaryDark,
        elevation: 4,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: ChessMindColors.surfaceElevated,
        contentTextStyle: GoogleFonts.inter(
          color: ChessMindColors.textPrimary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      dialogTheme: DialogTheme(
        backgroundColor: ChessMindColors.surfaceCard,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        titleTextStyle: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: ChessMindColors.textPrimary,
        ),
        contentTextStyle: GoogleFonts.inter(
          fontSize: 14,
          color: ChessMindColors.textSecondary,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: ChessMindColors.surfaceElevated,
        deleteIconColor: ChessMindColors.textSecondary,
        labelStyle: GoogleFonts.inter(
          color: ChessMindColors.textPrimary,
          fontSize: 13,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: ChessMindColors.accentGold,
        linearTrackColor: ChessMindColors.glassWhite,
      ),
      iconTheme: const IconThemeData(
        color: ChessMindColors.textPrimary,
        size: 24,
      ),
      listTileTheme: ListTileThemeData(
        textColor: ChessMindColors.textPrimary,
        iconColor: ChessMindColors.textSecondary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: ChessMindColors.accentGold,
      scaffoldBackgroundColor: const Color(0xFFf5f5f7),
      colorScheme: const ColorScheme.light(
        primary: ChessMindColors.accentGold,
        secondary: ChessMindColors.accentGoldLight,
        tertiary: ChessMindColors.info,
        error: ChessMindColors.error,
        surface: Colors.white,
        onPrimary: ChessMindColors.primaryDark,
        onSecondary: ChessMindColors.primaryDark,
        onSurface: Color(0xFF1a1a2e),
        onError: Colors.white,
      ),
      textTheme: GoogleFonts.interTextTheme(
        const Color(0xFF1a1a2e),
      ),
      cardTheme: CardTheme(
        color: Colors.white,
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF1a1a2e),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xFF1a1a2e),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ChessMindColors.accentGold,
          foregroundColor: ChessMindColors.primaryDark,
          elevation: 2,
          shadowColor: ChessMindColors.accentGold.withOpacity(0.3),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFF5F5F7),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.grey.shade300,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: ChessMindColors.accentGold, width: 2),
        ),
      ),
    );
  }
}
