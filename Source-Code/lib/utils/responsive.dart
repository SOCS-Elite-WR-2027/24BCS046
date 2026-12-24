import 'package:flutter/widgets.dart';
import '../constants/app_spacing.dart';

/// Responsive breakpoint helpers for Android and Chrome Web layouts.
abstract final class Responsive {
  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < AppSpacing.mobileMaxWidth;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= AppSpacing.mobileMaxWidth &&
        width < AppSpacing.tabletMaxWidth;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= AppSpacing.tabletMaxWidth;

  static int gridColumnCount(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= AppSpacing.tabletMaxWidth) return 3;
    if (width >= AppSpacing.mobileMaxWidth) return 2;
    return 1;
  }
}
