part of '../pages/settings_page.dart';

class _PrivacySection extends StatelessWidget {
  const _PrivacySection();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: AppStrings.privacyAndSecurity,
      child: _SeparatedColumn(
        children: [
          _SectionCardListTile(
            onTap: () => context.pushNamed(AppRoutes.twoFactorAuth),
            title: AppStrings.twoFactorAuth,
            subtitle: AppStrings.enableForAddedSecurity,
            trailing: Icon(
              LucideIcons.chevronRight,
              size: 20.r,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          _SectionCardListTile(
            onTap: () => context.pushNamed(AppRoutes.faq),
            title: AppStrings.faq,
            subtitle: AppStrings.frequentlyAskedQuestions,
            trailing: Icon(
              LucideIcons.chevronRight,
              size: 20.r,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          _SectionCardListTile(
            onTap: () => context.pushNamed(AppRoutes.termsOfService),
            title: AppStrings.termsOfService,
            subtitle: AppStrings.readOurTerms,
            trailing: Icon(
              LucideIcons.chevronRight,
              size: 20.r,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
