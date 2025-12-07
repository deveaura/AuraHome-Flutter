part of '../pages/home_page.dart';

class _HomeAppBar extends StatelessWidget {
  const _HomeAppBar();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Row(
        children: [
          _buildWeatherWidget(context),
          Spacer(),
          Row(
            spacing: 8.w,
            children: [
              _buildNotificationButton(context),
              _buildSettingsButton(context),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherWidget(BuildContext context) {
    return Row(
      spacing: 12.w,
      children: [
        Icon(
          LucideIcons.mapPin,
          size: 16.sp,
          color: Theme.of(context).colorScheme.onSurface,
        ),
        Column(
          children: [
            Row(
              spacing: 8.w,
              children: [
                _buildWeatherIcon(context),
                _buildTemperatureText(context),
              ],
            ),
            _buildWeatherStateText(context),
          ],
        ),
      ],
    );
  }

  Icon _buildWeatherIcon(BuildContext context) {
    return Icon(
      LucideIcons.sun500,
      size: 20.sp,
      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.8),
    );
  }

  Text _buildTemperatureText(BuildContext context) {
    return Text(
      "25° C",
      style: AppStyles.f16w400.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Text _buildWeatherStateText(BuildContext context) {
    return Text(
      "Partly Cloudy",
      style: AppStyles.f12w400.copyWith(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
      ),
    );
  }

  Widget _buildNotificationButton(BuildContext context) {
    return IconButton(
      onPressed: () {
        context.goNamed(AppRoutes.notifications);
      },
      style: IconButton.styleFrom(
        minimumSize: Size.zero,
        padding: EdgeInsets.all(8.r),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      icon: Icon(
        LucideIcons.bell,
        size: 24.sp,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Widget _buildSettingsButton(BuildContext context) {
    return IconButton(
      onPressed: () => context.goNamed(AppRoutes.settings),
      style: IconButton.styleFrom(
        minimumSize: Size.zero,
        padding: EdgeInsets.all(8.r),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      icon: Icon(
        LucideIcons.settings,
        size: 24.sp,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}
