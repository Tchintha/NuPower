import 'package:flutter/material.dart';

class PortalColors {
  static const Color brandPrimary = Color(0xFF0A6C63);
  static const Color brandPrimaryAlt = Color(0xFF0F8D80);
  static const Color brandAccent = Color(0xFF15A085);
  static const Color brandHighlight = Color(0xFF52E2B6);

  // Modern enhanced colors
  static const Color primaryGradientStart = Color(0xFF0A6C63);
  static const Color primaryGradientEnd = Color(0xFF0D9488);
  static const Color accentColor = Color(0xFFE6AF2E);
  static const Color surfaceColor = Color(0xFFF8F9F7);
  static const Color backgroundColor = Color(0xFFFFFFFF);

  static const Color pageSurfaceTop = Color(0xFFF5F7F4);
  static const Color pageSurfaceBottom = Color(0xFFEFF3EE);

  static const Color textSoftDark = Color(0xFF3A484D);
  static const Color textSoft = Color(0xFF445258);
  static const Color textSoftLight = Color(0xFFDEE6E8);

  static const Color quickFactsText = Color(0xFF5A391B);
  static const Color footerBackground = Color(0xFF4B341D);
  static const Color footerText = Color(0xFFD2DED8);

  static const Color success = Color(0xFF2E8B57);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFDC2626);
  static const Color info = Color(0xFF196FB5);

  // Additional modern colors
  static const Color gradientTeal = Color(0xFF0D9488);
  static const Color gradientLime = Color(0xFF10B981);
  static const Color gradientBlue = Color(0xFF3B82F6);
  static const Color gradientPurple = Color(0xFF8B5CF6);
  static const Color gradientPink = Color(0xFFEC4899);

  // Neutral colors
  static const Color neutralLight = Color(0xFFF3F4F6);
  static const Color neutralLighter = Color(0xFFF9FAFB);
  static const Color neutralDark = Color(0xFF1F2937);
  static const Color neutralGray = Color(0xFF6B7280);
}

class PortalGradients {
  static const LinearGradient pageBackground = LinearGradient(
    colors: [PortalColors.pageSurfaceTop, PortalColors.pageSurfaceBottom],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient shellBar = LinearGradient(
    colors: [Color(0xFFF8F9F7), Color(0xFFEAF4F2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient brand = LinearGradient(
    colors: [PortalColors.brandPrimary, PortalColors.brandPrimaryAlt],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Modern enhanced gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [PortalColors.primaryGradientStart, PortalColors.primaryGradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFE6AF2E), Color(0xFFF59E0B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient coolGradient = LinearGradient(
    colors: [Color(0xFF0D9488), Color(0xFF10B981)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient vibrantGradient = LinearGradient(
    colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient warmGradient = LinearGradient(
    colors: [Color(0xFFF59E0B), Color(0xFFEC4899)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient quickFacts = LinearGradient(
    colors: [Color(0xFFF6E6D4), Color(0xFFF1DBC4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient featureIcon = LinearGradient(
    colors: [PortalColors.brandPrimary, Color(0xFF14A08A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient successGradient = LinearGradient(
    colors: [PortalColors.success, Color(0xFF16A34A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient warningGradient = LinearGradient(
    colors: [PortalColors.warning, Color(0xFFD97706)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient infoGradient = LinearGradient(
    colors: [PortalColors.info, Color(0xFF1E40AF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Radial gradients for modern design
  static RadialGradient modernRadial(
      [Color? start, Color? end, Alignment? center]) {
    return RadialGradient(
      colors: [
        start ?? PortalColors.primaryGradientStart.withOpacity(0.1),
        end ?? PortalColors.primaryGradientEnd.withOpacity(0.05),
      ],
      center: center ?? Alignment.center,
      radius: 2,
    );
  }
}

class PortalShadows {
  static const BoxShadow subtle = BoxShadow(
    color: Color(0x0D000000),
    blurRadius: 6,
    offset: Offset(0, 2),
  );

  static const BoxShadow medium = BoxShadow(
    color: Color(0x1A000000),
    blurRadius: 12,
    offset: Offset(0, 4),
  );

  static const BoxShadow elevated = BoxShadow(
    color: Color(0x26000000),
    blurRadius: 20,
    offset: Offset(0, 8),
  );

  // Enhanced shadows for modern design
  static const BoxShadow soft = BoxShadow(
    color: Color(0x08000000),
    blurRadius: 4,
    offset: Offset(0, 1),
  );

  static const BoxShadow prominent = BoxShadow(
    color: Color(0x33000000),
    blurRadius: 24,
    offset: Offset(0, 12),
  );

  static const List<BoxShadow> subtleList = [subtle];
  static const List<BoxShadow> mediumList = [medium];
  static const List<BoxShadow> elevatedList = [elevated];
  static const List<BoxShadow> softList = [soft];
  static const List<BoxShadow> prominentList = [prominent];
}

class PortalBorders {
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXL = 20.0;
  static const double radiusRound = 999.0;
}

class PortalAnimationDurations {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration verySlow = Duration(milliseconds: 800);
}

class PortalAnimations {
  static const Curve easeOutCubic = Cubic(0.215, 0.61, 0.355, 1);
  static const Curve easeInOutCubic = Cubic(0.645, 0.045, 0.355, 1);
}
