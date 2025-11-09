part of '../../pages/otp/otp_verification_page.dart';

class _CoolDownTimer extends StatelessWidget {
  final int _coolDownSeconds;

  const _CoolDownTimer(this._coolDownSeconds);

  @override
  Widget build(BuildContext context) {
    final timeString = formatSecondsToTimer(_coolDownSeconds);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            LucideIcons.clock,
            size: 14.r,
            color: Theme.of(context).colorScheme.primary,
          ),
          6.horizontalSpace,
          Text(
            "${AppStrings.resendAvailableIn} $timeString",
            style: AppStyles.f12w400.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
