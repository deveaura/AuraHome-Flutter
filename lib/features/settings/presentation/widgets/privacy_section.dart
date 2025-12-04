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
            title: AppStrings.firebaseTopics,
            subtitle: AppStrings.testFirebaseIntegration,
            trailing: Icon(
              LucideIcons.chevronRight,
              size: 20.r,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            onTap: () => context.pushNamed(AppRoutes.firebaseTopics),
          ),
          _SectionCardListTile(
            title: AppStrings.aiModelSensitivity,
            subtitle: AppStrings.adjustDetectionThresholds,
            trailing: Icon(
              LucideIcons.chevronRight,
              size: 20.r,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          _SectionCardListTile(
            title: AppStrings.dataRetention,
            subtitle: AppStrings.manageLocalStorage,
            trailing: Icon(
              LucideIcons.chevronRight,
              size: 20.r,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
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
        ],
      ),
    );
  }
}
