part of '../pages/home_page.dart';

class _HomeAppBar extends StatelessWidget {
  const _HomeAppBar();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Row(
        children: [
          _WeatherWidget(),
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

/// Widget that displays current weather information or loading/error states
class _WeatherWidget extends StatelessWidget {
  const _WeatherWidget();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) => current.maybeWhen(
        fetchingWeather: () => true,
        fetchedWeather: (_) => true,
        weatherError: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        return state.maybeWhen(
          fetchingWeather: () => _WeatherLoadingIndicator(),
          fetchedWeather: (weather) => _WeatherDisplay(weather: weather),
          weatherError: (failure) => _WeatherErrorDisplay(failure: failure),
          orElse: () => _WeatherLoadingIndicator(), // Initial state
        );
      },
    );
  }
}

/// Loading indicator for weather data using Skeletonizer
class _WeatherLoadingIndicator extends StatelessWidget {
  const _WeatherLoadingIndicator();

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: Row(
        spacing: 12.w,
        children: [
          Skeleton.keep(
            child: Icon(
              LucideIcons.mapPin,
              size: 16.sp,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Skeleton.unite(
                child: Row(
                  spacing: 8.w,
                  children: [
                    Icon(LucideIcons.sun, size: 20.sp),
                    Text("25", style: AppStyles.f16w400),
                    Text(
                      "°C",
                      style: AppStyles.f16w400.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
              Text("Loading weather", style: AppStyles.f12w400),
            ],
          ),
        ],
      ),
    );
  }
}

/// Display weather data with icon, temperature, and description
class _WeatherDisplay extends StatelessWidget {
  final WeatherSummary? weather;

  const _WeatherDisplay({required this.weather});

  @override
  Widget build(BuildContext context) {
    if (weather == null) {
      return _WeatherLoadingIndicator();
    }

    return Row(
      spacing: 12.w,
      children: [
        Icon(
          LucideIcons.mapPin,
          size: 16.sp,
          color: Theme.of(context).colorScheme.onSurface,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: 8.w,
              children: [
                _buildWeatherIcon(context),
                _buildTemperatureText(context),
              ],
            ),
            _buildWeatherDescription(context),
          ],
        ),
      ],
    ).animate().fadeIn(duration: 300.ms);
  }

  Widget _buildWeatherIcon(BuildContext context) {
    final icon = WeatherIconMapper.getIcon(
      weather!.conditionId,
      weather!.iconCode,
    );

    return Icon(
      icon,
      size: 20.sp,
      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.8),
    );
  }

  Widget _buildTemperatureText(BuildContext context) {
    final temp = weather!.tempC.round();
    return Text(
      "$temp°C",
      style: AppStyles.f16w400.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Widget _buildWeatherDescription(BuildContext context) {
    return Text(
      weather!.description.capitalize(),
      style: AppStyles.f12w400.copyWith(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
      ),
    );
  }
}

/// Display weather error with retry option
class _WeatherErrorDisplay extends StatelessWidget {
  final Failure failure;

  const _WeatherErrorDisplay({required this.failure});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.read<HomeCubit>().refreshWeather(),
      child: Row(
        spacing: 12.w,
        children: [
          Icon(
            LucideIcons.mapPin,
            size: 16.sp,
            color: Theme.of(context).colorScheme.error.withValues(alpha: 0.7),
          ),
          Icon(
            LucideIcons.cloudOff,
            size: 20.sp,
            color: Theme.of(context).colorScheme.error.withValues(alpha: 0.7),
          ),
          Text(
            AppStrings.weatherRetry,
            style: AppStyles.f12w400.copyWith(
              color: Theme.of(context).colorScheme.error.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    ).animate().shake(duration: 400.ms);
  }
}

/// Extension to capitalize first letter of a string
extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}
