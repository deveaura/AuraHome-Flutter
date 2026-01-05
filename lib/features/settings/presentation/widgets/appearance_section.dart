part of '../pages/settings_page.dart';

class _AppearanceSection extends StatelessWidget {
  const _AppearanceSection();

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: AppStrings.appearance,
      child: _SectionCardListTile(
        onTap: () => context.read<ThemeCubit>().toggleThemeMode(),
        title: AppStrings.darkMode,
        subtitle: AppStrings.reduceEyeStrain,
        trailing: _buildToggle(context),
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
