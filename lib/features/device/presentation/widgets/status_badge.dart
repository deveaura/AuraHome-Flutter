import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/theme/app_styles.dart';

/// A reusable status badge widget that displays text with colored background
/// Commonly used to show "Active", status levels, or other status indicators
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.text,
    required this.backgroundColor,
    required this.textColor,
  });

  final String text;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Skeleton.leaf(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: backgroundColor.withValues(alpha: 0.1),
          border: Border.all(
            color: backgroundColor.withValues(alpha: 0.2),
            width: 0.8.r,
          ),
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: Text(text, style: AppStyles.f12w500.copyWith(color: textColor)),
      ),
    );
  }
}
