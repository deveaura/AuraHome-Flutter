import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/app_strings.dart';
import '../../shared/presentation/widgets/app_toast.dart';
import '../../shared/presentation/widgets/loading_dialog.dart';

/// Utilities for opening URLs consistently across the app.
///
/// Behavior:
/// - Optionally shows a loading dialog while checking/launching the URL.
/// - Verifies `canLaunchUrl` and shows an error toast (`AppStrings.couldNotLaunchUrl`) when not launchable.
/// - Attempts to `launchUrl` with an optional `LaunchMode`.
/// - Closes the loading dialog and shows an error toast on failure.
class UrlUtils {
  UrlUtils._();

  /// Opens [url] showing a loading dialog while performing the operation.
  ///
  /// If [mode] is not provided, uses the platform default. Set [showLoading]
  /// to `false` to disable the loading dialog.
  static Future<void> openUrl(
    BuildContext context,
    Uri url, {
    LaunchMode? mode,
    bool showLoading = true,
  }) async {
    if (showLoading) LoadingDialog.show(context);

    try {
      final canLaunch = await canLaunchUrl(url);
      if (!context.mounted) return;

      if (!canLaunch) {
        if (showLoading && context.canPop()) context.pop();

        AppToast.show(
          context: context,
          type: AppToastType.error,
          description: AppStrings.couldNotLaunchUrl,
        );
        return;
      }

      final success = await launchUrl(
        url,
        mode: mode ?? LaunchMode.platformDefault,
      );
      if (!context.mounted) return;

      if (showLoading && context.canPop()) context.pop();

      if (!success) {
        AppToast.show(
          context: context,
          type: AppToastType.error,
          description: AppStrings.couldNotLaunchUrl,
        );
      }
    } catch (_) {
      if (showLoading && context.mounted && context.canPop()) context.pop();

      if (context.mounted) {
        AppToast.show(
          context: context,
          type: AppToastType.error,
          description: AppStrings.couldNotLaunchUrl,
        );
      }
    }
  }
}
