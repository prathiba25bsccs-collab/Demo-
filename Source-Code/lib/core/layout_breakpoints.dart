/// Responsive width breakpoints used by the TrafficFine Tracker layout shell.
enum ScreenSizeClass {
  /// Phones and narrow windows (< 600 logical pixels).
  compact,

  /// Tablets and medium windows (600–1023 logical pixels).
  medium,

  /// Desktops and wide web viewports (>= 1024 logical pixels).
  expanded;

  bool get isCompact => this == ScreenSizeClass.compact;
  bool get isMedium => this == ScreenSizeClass.medium;
  bool get isExpanded => this == ScreenSizeClass.expanded;
}

/// Shared layout constants and breakpoint helpers.
abstract final class LayoutBreakpoints {
  static const double compactMaxWidth = 600;
  static const double mediumMaxWidth = 1024;
  static const double maxContentWidth = 1200;
  static const double minFooterViewportHeight = 420;

  static ScreenSizeClass fromWidth(double width) {
    if (width < compactMaxWidth) {
      return ScreenSizeClass.compact;
    }
    if (width < mediumMaxWidth) {
      return ScreenSizeClass.medium;
    }
    return ScreenSizeClass.expanded;
  }
}
