import 'package:flutter/material.dart';

/// Responsive helpers used to switch layouts based on screen width.
class Responsive {
  Responsive._();

  static const double mobileMax = 600;
  static const double tabletMax = 1024;

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < mobileMax;

  static bool isTablet(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return w >= mobileMax && w < tabletMax;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= tabletMax;
}

/// Returns a hero "name" font size that scales between mobile and desktop.
double responsiveHeroFontSize(BuildContext context) {
  final w = MediaQuery.of(context).size.width;
  if (w < 600) return 44;
  if (w < 900) return 64;
  if (w < 1200) return 80;
  return 96;
}

/// Standard horizontal padding that scales with screen width.
EdgeInsets responsiveHorizontalPadding(BuildContext context) {
  final w = MediaQuery.of(context).size.width;
  if (w < 600) return const EdgeInsets.symmetric(horizontal: 20);
  if (w < 1024) return const EdgeInsets.symmetric(horizontal: 40);
  return const EdgeInsets.symmetric(horizontal: 80);
}

/// Max content width so that sections don't stretch too wide on huge screens.
double maxContentWidth = 1280;
