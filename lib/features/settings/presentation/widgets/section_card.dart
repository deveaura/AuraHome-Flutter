part of '../pages/settings_page.dart';

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitleText(context, title: title),
        5.verticalSpace,
        Material(
          clipBehavior: Clip.hardEdge,
          color: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
            side: BorderSide(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.1),
              width: 1.r,
            ),
          ),
          child: child,
        ),
      ],
    );
  }

  Text _buildSectionTitleText(BuildContext context, {required String title}) {
    return Text(
      title,
      style: AppStyles.f18w600.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}

class _SectionCardListTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showTrailingArrow;

  const _SectionCardListTile({
    required this.title,
    required this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.showTrailingArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      minTileHeight: 0,
      minLeadingWidth: 0,
      minVerticalPadding: 0,
      horizontalTitleGap: 12.w,
      contentPadding: EdgeInsets.all(16.r),
      leading: leading,
      title: Text(
        title,
        style: AppStyles.f16w600.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
      subtitle: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Text(
          subtitle,
          maxLines: 1,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ),
      trailing: (trailing != null)
          ? trailing
          : (showTrailingArrow)
          ? Icon(
              context.locale == AppLocals.arabicLocal
                  ? LucideIcons.chevronLeft
                  : LucideIcons.chevronRight,
              size: 20.r,
              color: Theme.of(context).colorScheme.onSurface,
            )
          : null,
    );
  }
}

class _SeparatedColumn extends StatelessWidget {
  final List<Widget> children;
  const _SeparatedColumn({required this.children});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: children.length,
      itemBuilder: (context, index) => children[index],
      separatorBuilder: (context, index) => Divider(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
        thickness: 1.h,
        height: 1.h,
      ),
    );
  }
}
