part of '../pages/settings_page.dart';

class _AccountSection extends StatelessWidget {
  final User user;

  const _AccountSection({required this.user});

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: AppStrings.account,
      child: _SectionCardListTile(
        onTap: () {
          context.goNamed(AppRoutes.home);
          context.read<HubCubit>().navigateToPage(1);
        },
        leading: ProfileAvatar(fullName: user.name, size: 48.r),
        title: user.name,
        subtitle: user.email,
        showTrailingArrow: false,
      ),
    );
  }
}
