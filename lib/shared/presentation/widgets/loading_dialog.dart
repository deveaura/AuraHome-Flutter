import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoadingDialog extends StatelessWidget {
  final double? size;
  const LoadingDialog({super.key, this.size});

  static Future<void> show(BuildContext context, {Color? color}) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        if (color == null) {
          return const LoadingDialog();
        } else {
          return Container(color: color, child: const LoadingDialog());
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: Theme.of(
          context,
        ).colorScheme.primaryFixedDim.withValues(alpha: 0.8),
        strokeWidth: (size == null) ? 2.sp : (size! / 12).sp,
      ),
    );
  }
}
