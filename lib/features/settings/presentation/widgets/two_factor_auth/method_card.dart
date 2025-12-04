part of '../../pages/two_factor_auth_page.dart';

class _MethodCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget badge;
  final String description;
  final List<String> features;
  final VoidCallback onTap;

  const _MethodCard({
    required this.icon,
    required this.title,
    required this.badge,
    required this.description,
    required this.features,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      clipBehavior: Clip.hardEdge,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          width: 1.r,
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: InkWell(
        onTap: onTap,
        splashColor: Theme.of(
          context,
        ).colorScheme.onSurface.withValues(alpha: 0.1),
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildIconCircle(context),
              16.horizontalSpace,
              Expanded(child: _buildContent(context)),
              Icon(
                LucideIcons.chevronRight,
                size: 20.sp,
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconCircle(BuildContext context) {
    return Container(
      width: 48.r,
      height: 48.r,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Icon(
          icon,
          size: 24.sp,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              title,
              style: AppStyles.f16w600.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            8.horizontalSpace,
            badge,
          ],
        ),
        4.verticalSpace,
        Text(
          description,
          style: AppStyles.f12w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
        8.verticalSpace,
        ...features.map(
          (feature) => Padding(
            padding: EdgeInsets.only(top: 4.h),
            child: _FeatureItem(text: feature),
          ),
        ),
      ],
    );
  }
}
