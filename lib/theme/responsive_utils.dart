import 'package:flutter/material.dart';

/// Centralized breakpoints and responsive helpers, so screens don't
/// each invent their own thresholds for "is this a tablet".
class ResponsiveUtils {
  ResponsiveUtils._();

  static const double tabletBreakpoint = 600;
  static const double desktopBreakpoint = 1024;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= tabletBreakpoint;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= desktopBreakpoint;

  /// Number of grid columns for food/restaurant grids, based on
  /// available width — used by GridView's crossAxisCount directly
  /// where a fixed column count fits better than maxCrossAxisExtent.
  static int gridColumns(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= desktopBreakpoint) return 5;
    if (width >= tabletBreakpoint) return 3;
    return 2;
  }

  /// Horizontal content padding — a bit more breathing room on
  /// wider screens instead of stretching content edge-to-edge.
  static double contentPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= desktopBreakpoint) return 48;
    if (width >= tabletBreakpoint) return 32;
    return 20;
  }

  /// Caps content width on very large screens so text/cards don't
  /// stretch uncomfortably wide (e.g. on a desktop-sized window).
  static double maxContentWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= desktopBreakpoint ? 1100 : width;
  }
}