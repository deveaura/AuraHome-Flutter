part of '../../pages/two_factor_auth_page.dart';

class _MethodBadge extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;

  const _MethodBadge({
    required this.text,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
  });

  factory _MethodBadge.easiest() {
    return _MethodBadge(
      text: AppStrings.emailMethodEasiestBadge,
      backgroundColor: const Color(0xFF00C950).withValues(alpha: 0.1),
      borderColor: const Color(0xFF00C950).withValues(alpha: 0.2),
      textColor: const Color(0xFF00A63E),
    );
  }

  factory _MethodBadge.mostSecure(BuildContext context) {
    return _MethodBadge(
      text: AppStrings.authenticatorMethodMostSecureBadge,
      backgroundColor: Theme.of(
        context,
      ).colorScheme.onSurface.withValues(alpha: 0.1),
      borderColor: Theme.of(
        context,
      ).colorScheme.onSurface.withValues(alpha: 0.2),
      textColor: Theme.of(context).colorScheme.onSurface,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: borderColor, width: 1.r),
      ),
      child: Text(text, style: AppStyles.f12w500.copyWith(color: textColor)),
    );
  }
}
