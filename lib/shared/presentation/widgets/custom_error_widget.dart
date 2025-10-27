import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_styles.dart';

class CustomErrorWidget extends StatelessWidget {
  final String title, description;
  final String svgIcon;
  final VoidCallback? onRetry;

  const CustomErrorWidget({
    super.key,
    this.svgIcon = VectorAsset.sadFace,
    this.title = AppStrings.errorOccurred,
    this.description = AppStrings.unexpectedError,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: BoxConstraints(maxWidth: 280.w),
        padding: EdgeInsets.all(2.5.r),
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: DottedBorder(
          options: RoundedRectDottedBorderOptions(
            radius: Radius.circular(12.r),
            color: Theme.of(context).colorScheme.onSurface,
            dashPattern: [6, 3],
          ),
          child: Padding(
            padding: EdgeInsets.all(20.r),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  VectorAsset.sadFace,
                  height: 36.sp,
                  width: 36.sp,
                  colorFilter: ColorFilter.mode(
                    Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.5),
                    BlendMode.srcIn,
                  ),
                ),
                6.verticalSpace,
                Text(
                  title,
                  style: AppStyles.f18w700.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                if (description.isNotEmpty) ...[
                  3.verticalSpace,
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: AppStyles.f16w400.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
