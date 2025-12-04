part of '../../pages/two_factor_auth_page.dart';

class _FeatureItem extends StatelessWidget {
  final String text;

  const _FeatureItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          LucideIcons.check,
          size: 16.sp,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
        ),
        8.horizontalSpace,
        Text(
          text,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }
}
