import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_styles.dart';

class CustomErrorWidget extends StatelessWidget {
  final double maxHeight;
  final double maxWidth;
  final String? title, description;
  final IconData icon;
  final Color? color;
  final Color? backgroundColor;
  final VoidCallback? onRetry;

  const CustomErrorWidget({
    super.key,
    this.maxHeight = 250,
    this.maxWidth = 320,
    this.icon = LucideIcons.memoryStick,
    this.title,
    this.description,
    this.color,
    this.backgroundColor,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: BoxConstraints(maxWidth: maxWidth, maxHeight: maxHeight),
        padding: EdgeInsets.all(2.5.r),
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: backgroundColor ?? Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: _buildDottedBorder(context),
      ),
    );
  }

  DottedBorder _buildDottedBorder(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        radius: Radius.circular(12.r),
        color: color ?? Theme.of(context).colorScheme.onSurface,
        dashPattern: [6, 3],
      ),
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildIcon(context),
              6.verticalSpace,
              _buildTitleText(context),
              if ((description ?? '').isNotEmpty) ...[
                3.verticalSpace,
                _buildDescriptionText(context),
              ],
              if (onRetry != null) ...[
                16.verticalSpace,
                _buildRetryButton(context),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Icon _buildIcon(BuildContext context) {
    return Icon(
      icon,
      size: 36.sp,
      color:
          color?.withValues(alpha: 0.5) ??
          Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
    );
  }

  Text _buildTitleText(BuildContext context) {
    return Text(
      title ?? AppStrings.errorOccurred,
      style: AppStyles.f18w700.copyWith(
        color: color ?? Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Text _buildDescriptionText(BuildContext context) {
    return Text(
      description ?? AppStrings.unexpectedError,
      textAlign: TextAlign.center,
      style: AppStyles.f16w400.copyWith(
        color:
            color?.withValues(alpha: 0.7) ??
            Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
      ),
    );
  }

  Widget _buildRetryButton(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onRetry,
      icon: Icon(Icons.refresh, size: 18.sp),
      label: Text(AppStrings.retry),
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      ),
    );
  }
}
