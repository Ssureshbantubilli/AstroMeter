// Responsive layout utilities for desktop and mobile
import 'package:flutter/material.dart';

class ResponsiveLayout {
  /// Get responsive padding based on screen width
  static EdgeInsets getPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) {
      return const EdgeInsets.all(48);
    } else if (width > 600) {
      return const EdgeInsets.all(32);
    }
    return const EdgeInsets.all(24);
  }

  /// Get responsive font scale (for mobile/tablet/desktop)
  static double getFontScale(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 1.1;
    if (width > 600) return 1.0;
    return 0.9;
  }

  /// Get max width for content
  static double getMaxWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 900;
    if (width > 600) return 600;
    return width - 48;
  }

  /// Check if screen is large (desktop)
  static bool isLargeScreen(BuildContext context) {
    return MediaQuery.of(context).size.width > 1200;
  }

  /// Check if screen is medium (tablet)
  static bool isMediumScreen(BuildContext context) {
    return MediaQuery.of(context).size.width > 600 &&
        MediaQuery.of(context).size.width <= 1200;
  }

  /// Check if screen is small (mobile)
  static bool isSmallScreen(BuildContext context) {
    return MediaQuery.of(context).size.width <= 600;
  }

  /// Get layout orientation
  static Orientation getOrientation(BuildContext context) {
    return MediaQuery.of(context).orientation;
  }

  /// Get responsive meter size
  static double getMeterSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 320;
    if (width > 600) return 280;
    return 240;
  }

  /// Build responsive column layout
  static Widget buildResponsiveLayout({
    required BuildContext context,
    required Widget child,
  }) {
    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: getMaxWidth(context)),
          child: Padding(padding: getPadding(context), child: child),
        ),
      ),
    );
  }
}
