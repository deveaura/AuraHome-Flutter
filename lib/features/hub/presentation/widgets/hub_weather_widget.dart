import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../core/utilities/weather_icon_mapper.dart';
import '../../core/hub_strings.dart';
import '../../domain/entities/weather_summary/weather_summary.dart';
import '../cubit/hub_cubit.dart';

class HubWeatherWidget extends StatelessWidget {
  const HubWeatherWidget({super.key});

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
          error: (failure) => _WeatherErrorDisplay(failure: failure),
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
              Text(HubStrings.loadingWeather, style: AppStyles.f12w400),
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

  const _WeatherErrorDisplay({required this.failure});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.read<HubCubit>().refreshWeather(),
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
            HubStrings.weatherRetry,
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
