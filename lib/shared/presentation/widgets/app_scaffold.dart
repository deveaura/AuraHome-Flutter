import 'package:flutter/material.dart';

import 'fade_shader_mask.dart';

/// A reusable scaffold widget that provides consistent layout structure
/// across the app with background image, app bar, and optional bottom widget.
class AppScaffold extends StatelessWidget {
  /// The main content to display in the center of the scaffold.
  final Widget child;

  /// Optional widget to display at the bottom of the scaffold.
  /// Typically used for navigation bars or bottom sheets.
  final Widget? bottomWidget;

  /// Whether to apply SafeArea to the bottom.
  /// Defaults to false to allow bottom widgets to extend to screen edge.
  final bool safeAreaBottom;

  /// Whether to show the app bar.
  /// Defaults to true.
  final bool showAppBar;

  const AppScaffold({
    super.key,
    required this.child,
    this.bottomWidget,
    this.showAppBar = true,
    this.safeAreaBottom = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height,
        child: showAppBar
            ? SafeArea(
                bottom: safeAreaBottom,
                child: Stack(
                  fit: StackFit.expand,
                  alignment: AlignmentGeometry.topCenter,
                  children: [
                    if (bottomWidget != null)
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: bottomWidget!,
                      ),
                    FadeShaderMask(
                      endAlignment: Alignment.topCenter,
                      fadeStart: 0.75,
                      child: Center(child: child),
                    ),
                  ].reversed.toList(), // App bar and bottom widget stay on top
                ),
              )
            : child,
      ),
    );
  }
}
