import 'package:flutter/widgets.dart';

/// Material Design 3 width breakpoints (in logical pixels / dp).
enum WindowSizeClass {
  compact, // < 600dp
  medium, // 600dp .. < 840dp
  expanded, // 840dp .. < 1200dp
  large, // 1200dp .. < 1600dp
  extraLarge, // >= 1600dp
}

abstract final class Breakpoints {
  static const double mediumMinWidth = 600;
  static const double expandedMinWidth = 840;
  static const double largeMinWidth = 1200;
  static const double extraLargeMinWidth = 1600;

  static WindowSizeClass fromWidth(double width) {
    final safeWidth = width.isFinite ? width : 0.0;
    if (safeWidth >= extraLargeMinWidth) return WindowSizeClass.extraLarge;
    if (safeWidth >= largeMinWidth) return WindowSizeClass.large;
    if (safeWidth >= expandedMinWidth) return WindowSizeClass.expanded;
    if (safeWidth >= mediumMinWidth) return WindowSizeClass.medium;
    return WindowSizeClass.compact;
  }

  static WindowSizeClass of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return fromWidth(width);
  }

  static bool isAtLeast(BuildContext context, WindowSizeClass minimum) {
    return of(context).index >= minimum.index;
  }

  static bool isCompact(BuildContext context) =>
      of(context) == WindowSizeClass.compact;

  static bool isMediumOrWider(BuildContext context) =>
      isAtLeast(context, WindowSizeClass.medium);

  static bool isExpandedOrWider(BuildContext context) =>
      isAtLeast(context, WindowSizeClass.expanded);

  /// Resolves a value for the current [WindowSizeClass], falling back downward
  /// to smaller classes when wider overrides are omitted.
  static T resolve<T>(
    BuildContext context, {
    required T compact,
    T? medium,
    T? expanded,
    T? large,
    T? extraLarge,
  }) {
    return switch (of(context)) {
      WindowSizeClass.extraLarge =>
        extraLarge ?? large ?? expanded ?? medium ?? compact,
      WindowSizeClass.large => large ?? expanded ?? medium ?? compact,
      WindowSizeClass.expanded => expanded ?? medium ?? compact,
      WindowSizeClass.medium => medium ?? compact,
      WindowSizeClass.compact => compact,
    };
  }
}

extension WindowSizeClassContextX on BuildContext {
  WindowSizeClass get windowSizeClass => Breakpoints.of(this);
  bool get isCompactWindow => Breakpoints.isCompact(this);
  bool get isExpandedWindow => Breakpoints.isExpandedOrWider(this);
}
