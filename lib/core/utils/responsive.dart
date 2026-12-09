import 'package:flutter/widgets.dart';

/// Breakpoints and layout helpers shared by all sections.
abstract final class Responsive {
  static const double mobile = 600;
  static const double tablet = 900;
  static const double maxContentWidth = 1100;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < mobile;

  static bool isCompactNav(BuildContext context) =>
      MediaQuery.sizeOf(context).width < 760;

  /// Number of grid columns for a given available width.
  static int columns(double width, {int max = 3}) {
    final cols = width >= tablet ? 3 : (width >= mobile ? 2 : 1);
    return cols > max ? max : cols;
  }

  /// Width of a single grid item for [columns] items separated by [gap].
  static double itemWidth(double width, int columns, double gap) =>
      (width - gap * (columns - 1)) / columns;
}
