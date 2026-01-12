import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// A reusable circular container with an icon
/// Used across device views to display sensor/device type icons
class CircularIconContainer extends StatelessWidget {
  const CircularIconContainer({
    super.key,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    this.size = 64,
    this.iconSize = 32,
  });

  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.r,
      height: size.r,
      decoration: BoxDecoration(
        color: backgroundColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(size > 50 ? 100.r : 10.r),
      ),
      child: Icon(icon, color: iconColor, size: iconSize.sp),
    );
  }
}
