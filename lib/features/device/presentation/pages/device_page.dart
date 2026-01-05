import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' hide DeviceType;
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_preferences.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/dependencies/injection_container.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../core/utilities/timeago_formatter.dart';
import '../../../../shared/domain/values/device_type.dart';
import '../../../../shared/presentation/cubit/session/session_cubit.dart';
import '../../../home/domain/entities/device.dart';
import '../../../notifications/domain/entities/app_notification.dart';
import '../../../notifications/domain/repositories/notifications_repository.dart';
import '../cubit/device_cubit.dart';

part 'device_location_widget.dart';
part 'dgp_view.dart';
part 'dlp_view.dart';
part 'gtp_view.dart';
part 'sensor_status.dart';
part 'tep_view.dart';

class DevicePage extends StatefulWidget {
  final Device device;

  const DevicePage({super.key, required this.device});

  @override
  State<DevicePage> createState() => _DevicePageState();
}

class _DevicePageState extends State<DevicePage> {
  late String _currentLocation;

  @override
  void initState() {
    super.initState();
    _currentLocation = widget.device.location;
  }

  /// Updates the current location and rebuilds the AppBar
  void _updateLocation(String newLocation) {
    setState(() {
      _currentLocation = newLocation;
    });
  }

  void _showLocationUpdateDialog(BuildContext context) {
    final cubit = context.read<DeviceCubit>();
    showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider.value(
        value: cubit,
        child: Dialog(
          backgroundColor: Theme.of(context).colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: _DeviceLocationWidget(
            deviceId: widget.device.id,
            initialLocation: _currentLocation,
            onLocationUpdated: (newLocation) {
              _updateLocation(newLocation);
              Navigator.of(dialogContext).pop();
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = getIt<DeviceCubit>();
        // Get authenticated user from SessionCubit
        final sessionState = context.read<SessionCubit>().state;
        sessionState.maybeWhen(
          authenticated: (user, _) {
            // Connect to MQTT with user's credentials
            final clientId =
                'flutter_client_${DateTime.now().millisecondsSinceEpoch}';
            cubit.connectMqtt(clientId, user.mqttUsername, user.mqttPassword);
          },
          orElse: () {},
        );
        return cubit;
      },
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: _buildAppBar(context),
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: widget.device.type.when(
                  dgp: () => DGPView(
                    device: widget.device,
                    onLocationUpdated: _updateLocation,
                  ),
                  dlp: () => DLPView(
                    device: widget.device,
                    onLocationUpdated: _updateLocation,
                  ),
                  gtp: () => GTPView(
                    device: widget.device,
                    onLocationUpdated: _updateLocation,
                  ),
                  tep: () => TEPView(
                    device: widget.device,
                    onLocationUpdated: _updateLocation,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      centerTitle: true,
      actionsPadding: EdgeInsetsDirectional.only(end: 16.w),
      title: Text(
        _currentLocation,
        style: AppStyles.f20w600.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
      leading: BackButton(
        onPressed: () => context.pop(),
        color: Theme.of(context).colorScheme.onSurface,
      ),
      actions: [
        IconButton(
          onPressed: () => _showLocationUpdateDialog(context),
          style: IconButton.styleFrom(
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            padding: EdgeInsets.all(8.r),
            minimumSize: Size.zero,
          ),
          icon: Icon(
            LucideIcons.penTool,
            color: Theme.of(context).colorScheme.onSurface,
            size: 20.sp,
          ),
        ),
      ],
      shape: Border(
        bottom: BorderSide(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          width: 1.r,
        ),
      ),
    );
  }
}
