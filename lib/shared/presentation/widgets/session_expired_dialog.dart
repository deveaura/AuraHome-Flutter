import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_styles.dart';

class SessionExpiredDialog extends StatelessWidget {
  final VoidCallback onPressed;

  const SessionExpiredDialog._(this.onPressed);

  static Future<void> show(
    BuildContext context, {
    required VoidCallback onPressed,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => SessionExpiredDialog._(onPressed),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      backgroundColor: Theme.of(context).colorScheme.surface,
      title: Text(
        AppStrings.sessionExpired,
        style: AppStyles.f22w400.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
      content: Text(
        AppStrings.youHaveToLoginAgain,
        style: AppStyles.f14w400.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
      actions: [_buildCloseAppButton(context)],
    );
  }

  TextButton _buildCloseAppButton(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
        overlayColor: Theme.of(context).colorScheme.onPrimary,
      ),
      child: Text(
        AppStrings.continueText,
        style: AppStyles.f14w400.copyWith(
          color: Theme.of(context).colorScheme.onPrimary,
        ),
      ),
    );
  }
}
