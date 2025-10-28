import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthElevatedButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final TextStyle textStyle;
  final Color buttonColor;
  final bool isLoading;
  const AuthElevatedButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.textStyle,
    required this.buttonColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: (isLoading) ? null : onPressed,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: buttonColor,
        disabledBackgroundColor: buttonColor,
        overlayColor: Theme.of(context).colorScheme.onPrimary,
        surfaceTintColor: Theme.of(context).colorScheme.onPrimary,
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      ),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Text Widget: Always present for layout, but invisible when loading
            Opacity(
              opacity: isLoading ? 0.0 : 1.0,
              child: Text(text, style: textStyle),
            ),
            // Loading Indicator: Only visible when loading
            if (isLoading)
              SizedBox(
                height: textStyle.fontSize,
                width: textStyle.fontSize,
                child: CircularProgressIndicator(
                  strokeWidth: 2.sp,
                  color:
                      textStyle.color ??
                      Theme.of(context).colorScheme.onPrimary,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
