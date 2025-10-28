import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_styles.dart';

enum AppToastType { success, error, info, warning }

class AppToast extends ToastificationItem {
  AppToast({required super.builder, required super.alignment});

  static ToastificationItem show({
    required BuildContext context,
    required AppToastType type,
    String? title,
    required String description,
  }) {
    // Map AppToastType to ToastificationType
    final toastificationType = (type == AppToastType.success)
        ? ToastificationType.success
        : (type == AppToastType.error)
        ? ToastificationType.error
        : (type == AppToastType.info)
        ? ToastificationType.info
        : ToastificationType.warning;

    final fillColor = (type == AppToastType.success)
        ? AppColors.safeGreenColor
        : (type == AppToastType.error)
        ? AppColors.signalRedColor
        : (type == AppToastType.info)
        ? AppColors.trustTealColor
        : AppColors.alertAmberColor;

    final foregroundColor = AppColors.whiteColor;

    final titleText = (title != null)
        ? title
        : (type == AppToastType.success)
        ? AppStrings.success
        : (type == AppToastType.error)
        ? AppStrings.errorOccurred
        : (type == AppToastType.info)
        ? AppStrings.note
        : AppStrings.warning;

    return toastification.show(
      context: context,
      style: ToastificationStyle.fillColored,
      primaryColor: fillColor,
      foregroundColor: foregroundColor,
      type: toastificationType,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      title: Text(
        titleText,
        style: AppStyles.f16w400.copyWith(color: foregroundColor),
      ),
      description: Text(
        description,
        style: AppStyles.f14w400.copyWith(color: Colors.white),
      ),
      alignment: AlignmentDirectional.topEnd,
      animationDuration: const Duration(milliseconds: 500),
      autoCloseDuration: const Duration(seconds: 4),
      closeButton: const ToastCloseButton(showType: CloseButtonShowType.always),
      showProgressBar: true,
      pauseOnHover: true,
      showIcon: true,
    );
  }
}
