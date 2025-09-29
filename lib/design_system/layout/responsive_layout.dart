import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget? ultraWideLayout;
  final Widget? wideLayout;
  final Widget narrowLayout;

  const ResponsiveLayout({
    super.key,
    this.ultraWideLayout,
    this.wideLayout,
    required this.narrowLayout,
  });

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 650;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width < 1100 &&
      MediaQuery.of(context).size.width >= 650;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100 && kIsWeb;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        debugPrint('Width: ${constraints.maxWidth}');
        if (constraints.maxWidth > 1000) {
          return ultraWideLayout ?? wideLayout ?? narrowLayout;
        } else if (constraints.maxWidth > 650 && constraints.maxWidth <= 1000) {
          return wideLayout ?? narrowLayout;
        } else {
          return narrowLayout;
        }
      },
    );
  }
}
