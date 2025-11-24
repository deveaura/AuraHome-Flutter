part of '../pages/settings_page.dart';

class _AccountSection extends StatelessWidget {
  const _AccountSection();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: AppStrings.account,
      child: _SectionCardListTile(
        leading: ProfileAvatar(fullName: "Sarah Johnson", size: 48.r),
        title: "Sarah Johnson",
        subtitle: "email@example.com",
        trailing: _buildUserTag(context),
      ),
    );
  }

  Container _buildUserTag(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7.r),
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.2),
          width: 1.r,
        ),
      ),
      child: Text(
        AppStrings.user,
        style: AppStyles.f12w500.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}
