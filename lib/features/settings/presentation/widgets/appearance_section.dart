part of '../pages/settings_page.dart';

class _AppearanceSection extends StatelessWidget {
  const _AppearanceSection();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: AppStrings.appearance,
      child: _SeparatedColumn(
        children: [
          _SectionCardListTile(
            onTap: () => context.read<ThemeCubit>().toggleThemeMode(),
            title: AppStrings.darkMode,
            subtitle: AppStrings.reduceEyeStrain,
            trailing: _buildToggle(context),
          ),
          _SectionCardListTile(
            onTap: () => _showLanguageBottomSheet(context),
            title: AppStrings.language,
            subtitle: AppStrings.selectLanguage,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 8.w,
              children: [
                Text(
                  _getCurrentLanguageName(context),
                  style: AppStyles.f14w500.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
                Icon(
                  LucideIcons.chevronRight,
                  size: 20.r,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getCurrentLanguageName(BuildContext context) {
    return context.locale == AppLocals.englishLocal
        ? AppStrings.english
        : AppStrings.arabic;
  }

  void _showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (bottomSheetContext) => SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Text(
                  AppStrings.language,
                  style: AppStyles.f20w600.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              Divider(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.1),
                thickness: 1.h,
                height: 16.h,
              ),
              _LanguageTile(
                languageName: AppStrings.english,
                locale: AppLocals.englishLocal,
                isSelected: context.locale == AppLocals.englishLocal,
                onTap: () {
                  context.setLocale(AppLocals.englishLocal);
                  bottomSheetContext.pop();
                },
              ),
              _LanguageTile(
                languageName: AppStrings.arabic,
                locale: AppLocals.arabicLocal,
                isSelected: context.locale == AppLocals.arabicLocal,
                onTap: () {
                  context.setLocale(AppLocals.arabicLocal);
                  bottomSheetContext.pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggle(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        return Switch(
          value: state.themeMode == ThemeMode.dark,
          onChanged: (_) => context.read<ThemeCubit>().toggleThemeMode(),
          trackOutlineWidth: WidgetStateProperty.resolveWith(
            (states) => !states.contains(WidgetState.selected) ? 1.r : 0,
          ),
          thumbColor: WidgetStatePropertyAll(
            Theme.of(context).colorScheme.onSurface,
          ),
          trackColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? Theme.of(context).colorScheme.secondary.withValues(alpha: 0.8)
                : Theme.of(context).colorScheme.surface,
          ),
        );
      },
    );
  }
}

class _LanguageTile extends StatelessWidget {
  final String languageName;
  final Locale locale;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageTile({
    required this.languageName,
    required this.locale,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      title: Text(
        languageName,
        style: AppStyles.f16w500.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
      trailing: isSelected
          ? Icon(
              LucideIcons.check,
              size: 24.r,
              color: Theme.of(context).colorScheme.secondary,
            )
          : null,
    );
  }
}
