import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Provides the standard card decoration used across all device view pages.
/// This includes surface color, border styling, and rounded corners.
class DeviceCardDecoration {
  DeviceCardDecoration._();

  /// Returns a [BoxDecoration] with standard card styling for device views
  static BoxDecoration build(BuildContext context) {
    return BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      border: Border.all(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
        width: 0.8.r,
      ),
      borderRadius: BorderRadius.circular(16.r),
    );
  }
}
