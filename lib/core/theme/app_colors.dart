import 'package:material_ui/material_ui.dart';

/// Centralized color tokens for the FleetFlow logistics SaaS design system.
abstract final class AppColors {
  // Brand / Primary Navy & Logistics Blue
  static const Color navy = Color(0xFF0F2942);
  static const Color navyDark = Color(0xFF091B2C);
  static const Color primary = Color(0xFF1A56DB);
  static const Color primaryLight = Color(0xFF3B82F6);
  static const Color primaryContainer = Color(0xFFEFF6FF);

  // Neutral Surfaces & Text
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF1F5F9);
  static const Color border = Color(0xFFE2E8F0);
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF64748B);

  // Semantic Status Colors
  static const Color success = Color(0xFF16A34A);
  static const Color successContainer = Color(0xFFDCFCE7);

  static const Color warning = Color(0xFFD97706);
  static const Color warningContainer = Color(0xFFFEF3C7);

  static const Color danger = Color(0xFFDC2626);
  static const Color dangerContainer = Color(0xFFFEE2E2);

  static const Color info = Color(0xFF2563EB);
  static const Color infoContainer = Color(0xFFDBEAFE);

  static const Color purple = Color(0xFF7C3AED);
  static const Color purpleContainer = Color(0xFFEDE9FE);

  static const Color neutralBadge = Color(0xFF475569);
  static const Color neutralBadgeContainer = Color(0xFFE2E8F0);
}
