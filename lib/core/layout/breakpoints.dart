import 'package:flutter/widgets.dart';

enum WindowClass { compact, medium, expanded }

abstract final class Breakpoints {
  static const double mediumMinWidth = 600;
  static const double expandedMinWidth = 1000;

  static WindowClass windowClassOf(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= expandedMinWidth) return WindowClass.expanded;
    if (width >= mediumMinWidth) return WindowClass.medium;
    return WindowClass.compact;
  }

  static bool isExpanded(BuildContext context) =>
      windowClassOf(context) == WindowClass.expanded;
}
