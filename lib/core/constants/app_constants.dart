import 'package:material_ui/material_ui.dart';

/// Application-wide constants for desktop layout and window configuration.
abstract final class AppConstants {
  static const String appName = 'Flutter Desktop';

  // Window defaults
  static const Size defaultWindowSize = Size(1200, 800);
  static const Size minWindowSize = Size(900, 600);

  // Layout defaults
  static const double sidebarExpandedWidth = 220;
  static const double sidebarCollapsedWidth = 72;
}
