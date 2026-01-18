import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../core/utilities/weather_icon_mapper.dart';
import '../../domain/entities/weather_summary.dart';
import '../cubit/hub_cubit.dart';

class HubWeatherWidget extends StatefulWidget {
  const HubWeatherWidget({super.key});

  @override
  State<HubWeatherWidget> createState() => _HubWeatherWidgetState();
}

class _HubWeatherWidgetState extends State<HubWeatherWidget>
    with WidgetsBindingObserver {
  bool _shouldRetryOnResume = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _shouldRetryOnResume) {
      _shouldRetryOnResume = false;
      context.read<HubCubit>().refreshWeather(
        local: context.locale.toLanguageTag(),
      );
    }
  }

  void _markForRetryOnResume() {
    _shouldRetryOnResume = true;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HubCubit, HubState>(
      buildWhen: (previous, current) =>
          previous.weatherState != current.weatherState,
      builder: (context, state) {
        return state.weatherState.when(
          initial: () => const _WeatherLoadingIndicator(),
          loading: () => const _WeatherLoadingIndicator(),
          loaded: (weather) => _WeatherDisplay(weather: weather),
          error: (failure) => _WeatherErrorDisplay(
            failure: failure,
            onNavigateToSettings: _markForRetryOnResume,
          ),
        );
      },
    );
  }
}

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
              Text(AppStrings.loadingWeather, style: AppStyles.f12w400),
            ],
          ),
        ],
      ),
    );
  }
}

class _WeatherDisplay extends StatelessWidget {
  final WeatherSummary? weather;

  const _WeatherDisplay({required this.weather});

  @override
  Widget build(BuildContext context) {
    if (weather == null) {
      return const _WeatherLoadingIndicator();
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

class _WeatherErrorDisplay extends StatelessWidget {
  final Failure failure;
  final VoidCallback onNavigateToSettings;

  const _WeatherErrorDisplay({
    required this.failure,
    required this.onNavigateToSettings,
  });

  @override
  Widget build(BuildContext context) {
    // Determine the specific error UI based on failure type
    return switch (failure) {
      LocationServiceDisabled() => _LocationServiceDisabledError(
        onNavigateToSettings: onNavigateToSettings,
      ),
      LocationPermissionDenied() => _LocationPermissionDeniedError(),
      LocationPermissionDeniedForever() =>
        _LocationPermissionPermanentlyDeniedError(
          onNavigateToSettings: onNavigateToSettings,
        ),
      _ => _GenericWeatherError(failure: failure),
    };
  }
}

class _LocationServiceDisabledError extends StatelessWidget {
  final VoidCallback onNavigateToSettings;

  const _LocationServiceDisabledError({required this.onNavigateToSettings});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        onNavigateToSettings();
        await Geolocator.openLocationSettings();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: Theme.of(
            context,
          ).colorScheme.errorContainer.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8.w,
          children: [
            Icon(
              LucideIcons.mapPinOff,
              size: 16.sp,
              color: Theme.of(context).colorScheme.error,
            ),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppStrings.locationServiceDisabled,
                    style: AppStyles.f12w400.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  Text(
                    AppStrings.enableLocationService,
                    style: AppStyles.f10w400.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.error.withValues(alpha: 0.7),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              LucideIcons.settings,
              size: 14.sp,
              color: Theme.of(context).colorScheme.error.withValues(alpha: 0.7),
            ),
          ],
        ),
      ),
    ).animate().shake(duration: 400.ms);
  }
}

class _LocationPermissionDeniedError extends StatelessWidget {
  const _LocationPermissionDeniedError();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<HubCubit>().fetchWeather(
          language: context.locale.toLanguageTag(),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: Theme.of(
            context,
          ).colorScheme.errorContainer.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8.w,
          children: [
            Icon(
              LucideIcons.shieldAlert,
              size: 16.sp,
              color: Theme.of(context).colorScheme.error,
            ),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppStrings.locationPermissionDenied,
                    style: AppStyles.f12w400.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  Text(
                    AppStrings.grantPermission,
                    style: AppStyles.f10w400.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.error.withValues(alpha: 0.7),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              LucideIcons.rotateCw,
              size: 14.sp,
              color: Theme.of(context).colorScheme.error.withValues(alpha: 0.7),
            ),
          ],
        ),
      ),
    ).animate().shake(duration: 400.ms);
  }
}

class _LocationPermissionPermanentlyDeniedError extends StatelessWidget {
  final VoidCallback onNavigateToSettings;

  const _LocationPermissionPermanentlyDeniedError({
    required this.onNavigateToSettings,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        onNavigateToSettings();
        await openAppSettings();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: Theme.of(
            context,
          ).colorScheme.errorContainer.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8.w,
          children: [
            Icon(
              LucideIcons.shieldX,
              size: 16.sp,
              color: Theme.of(context).colorScheme.error,
            ),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppStrings.locationPermissionPermanentlyDenied,
                    style: AppStyles.f12w400.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  Text(
                    AppStrings.openSettings,
                    style: AppStyles.f10w400.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.error.withValues(alpha: 0.7),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              LucideIcons.settings,
              size: 14.sp,
              color: Theme.of(context).colorScheme.error.withValues(alpha: 0.7),
            ),
          ],
        ),
      ),
    ).animate().shake(duration: 400.ms);
  }
}

class _GenericWeatherError extends StatelessWidget {
  final Failure failure;

  const _GenericWeatherError({required this.failure});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.read<HubCubit>().refreshWeather(
        local: context.locale.toLanguageTag(),
      ),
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

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}
