import 'package:flutter/material.dart';

class AppColors {
  // Brand colors matching the My Steps icon aesthetic (blue -> cyan -> mint)
  static const Color background = Color(0xFFF3F8FC); // Clean icy-blue tint
  static const Color darkBackground = Color(0xFF0B101B); // Deep obsidian midnight
  static const Color surface = Color(0xFFFFFFFF);
  static const Color darkSurface = Color(0xFF131B2B); // Elevated midnight slate
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color darkCardBg = Color(0xFF131B2B);

  // Primary Deep Blue (Primary action, active ring, active button)
  static const Color forestGreen = Color(0xFF1D4ED8);
  static const Color forestGreenLight = Color(0xFF2563EB);
  static const Color forestGreenDark = Color(0xFF1E3A8A);
  static const Color forestGreenAccent = Color(0xFF00D09C); // Fresh mint-green accent from icon

  // Soft Tint Blue (Progress track, light chips)
  static const Color softGreenTint = Color(0xFFE3F1FD);
  static const Color darkSoftGreenTint = Color(0xFF1A2A3A);
  static const Color softGreenBorder = Color(0xFFC8E2FA);

  // Star / Streak warm terracotta
  static const Color streakOrange = Color(0xFFF28F3B);
  static const Color streakBg = Color(0xFFFFF2E6);
  static const Color darkStreakBg = Color(0xFF302217);

  // Brand accents
  static const Color capyBrown = Color(0xFF00A8E8);
  static const Color capyHeadbandBlue = Color(0xFF0B63F6);

  // Text colors
  static const Color textDark = Color(0xFF0F1E33);
  static const Color textLight = Color(0xFFF0F5F2);
  static const Color textSecondary = Color(0xFF5B6E82);
  static const Color textSecondaryLight = Color(0xFFA0B0A8);
  static const Color textMuted = Color(0xFF94A6B8);
  static const Color textMutedDark = Color(0xFF62736B);

  // Borders & Dividers
  static const Color border = Color(0xFFE1ECF5);
  static const Color darkBorder = Color(0xFF1F2B40);
  static const Color divider = Color(0xFFEBF2F8);
  static const Color darkDivider = Color(0xFF1B2638);

  // Legacy/Activity colors
  static const Color walkColor = Color(0xFF1D4ED8);
  static const Color jogColor = Color(0xFF5E3A87);
  static const Color runColor = Color(0xFF5E3A87); // Elegancki, lekko ciemny fiolet

  // Bulletproof theme helpers (accepts bool or BuildContext)
  static bool isDark([dynamic contextOrBool]) {
    if (contextOrBool is bool) return contextOrBool;
    if (contextOrBool is BuildContext) {
      try {
        return Theme.of(contextOrBool).brightness == Brightness.dark;
      } catch (_) {
        return false;
      }
    }
    return false;
  }

  static Color bg([dynamic c]) => isDark(c) ? darkBackground : background;
  static Color card([dynamic c]) => isDark(c) ? darkCardBg : Colors.white;
  static Color cardBorder([dynamic c]) => isDark(c) ? darkBorder : border;
  static Color text([dynamic c]) => isDark(c) ? textLight : textDark;
  static Color subtext([dynamic c]) => isDark(c) ? textSecondaryLight : textSecondary;
  static Color tint([dynamic c]) => isDark(c) ? darkSoftGreenTint : softGreenTint;
  static Color starBg([dynamic c]) => isDark(c) ? darkStreakBg : streakBg;
}
