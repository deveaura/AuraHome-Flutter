part of 'device_page.dart';

class DLPView extends StatefulWidget {
  final Device device;
  final void Function(String)? onLocationUpdated;

  const DLPView({super.key, required this.device, this.onLocationUpdated});

  @override
  State<DLPView> createState() => _DLPViewState();
}

class _DLPViewState extends State<DLPView> {
  final ValueNotifier<int> _coolDownSeconds = ValueNotifier<int>(0);
  Timer? _coolDownTimer;

  @override
  void dispose() {
    _coolDownTimer?.cancel();
    _coolDownSeconds.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
  }

  void _startCoolDown() {
    _coolDownSeconds.value = 10;
    _coolDownTimer?.cancel();
    _coolDownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_coolDownSeconds.value > 0) {
        _coolDownSeconds.value--;
      } else {
        timer.cancel();
        _coolDownTimer = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeviceCubit, DeviceState>(
      buildWhen: (previous, current) => current.maybeWhen(
        mqttConnecting: () => true,
        mqttConnected: () => true,
        controlCommandSent: () =>
            false, // Don't rebuild on command sent, just listen
        orElse: () => false,
      ),
      listener: (context, state) {
        state.maybeWhen(
          controlCommandSent: () {
            // Start coolDown after successful command
            _startCoolDown();
          },
          controlCommandError: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(AppStrings.errorSendingCommand),
                backgroundColor: AppColors.signalRedColor,
              ),
            );
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        // Show skeleton while connecting
        final isLoading = state.maybeWhen(
          mqttConnecting: () => true,
          orElse: () => false,
        );

        return Skeletonizer(
          enabled: isLoading,
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 24.h),
                _buildDoorLockCard(context),
                SizedBox(height: 16.h),
                _buildRecentEventsSection(context),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Builds the door lock status card with lock icon and unlock button
  Widget _buildDoorLockCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: _buildCardDecoration(context),
      child: Column(
        children: [
          _buildDoorLockStatus(context),
          SizedBox(height: 40.h),
          _buildDoorLockButton(context),
        ],
      ),
    );
  }

  /// Builds the door lock status section with title, status text and icon
  Widget _buildDoorLockStatus(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [_buildStatusText(context), _buildLockIcon(context)],
    );
  }

  /// Builds the status text section showing door lock title and locked state
  Widget _buildStatusText(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.doorLock,
          style: AppStyles.f18w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          AppStrings.locked,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }

  /// Builds the circular lock icon with green background
  Widget _buildLockIcon(BuildContext context) {
    return Skeleton.leaf(
      child: Container(
        width: 64.r,
        height: 64.r,
        decoration: BoxDecoration(
          color: AppColors.safeGreenColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(100.r),
        ),
        child: Icon(
          LucideIcons.lock,
          color: AppColors.safeGreenColor,
          size: 32.sp,
        ),
      ),
    );
  }

  /// Builds the unlock door button with coolDown timer
  Widget _buildDoorLockButton(BuildContext context) {
    // Find the door lock control
    final doorLockControl = widget.device.controls.firstWhere(
      (control) => control.type == 'lock',
      orElse: () => widget.device.controls.first,
    );

    return SizedBox(
      width: double.infinity,
      height: 48.h,
      child: ValueListenableBuilder<int>(
        valueListenable: _coolDownSeconds,
        builder: (context, coolDown, child) {
          final isOnCoolDown = coolDown > 0;

          return OutlinedButton(
            onPressed: isOnCoolDown
                ? null
                : () {
                    // Start cooldown immediately when button is pressed
                    _startCoolDown();
                    final cubit = context.read<DeviceCubit>();
                    cubit.sendControlCommand(
                      mqttTopic: doorLockControl.mqttTopic,
                      controlId: doorLockControl.controlId,
                      controlType: doorLockControl.type,
                      command: 'on',
                    );
                  },
            style: OutlinedButton.styleFrom(
              backgroundColor: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.05),
              side: BorderSide(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.1),
                width: 0.8.r,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6.r),
              ),
            ),
            child: Text(
              isOnCoolDown
                  ? '${AppStrings.unlockDoor} (${coolDown}s)'
                  : AppStrings.unlockDoor,
              style: AppStyles.f14w500.copyWith(
                color: isOnCoolDown
                    ? Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.5)
                    : Theme.of(context).colorScheme.onSurface,
              ),
            ),
          );
        },
      ),
    );
  }

  /// Builds the card container decoration with border and rounded corners
  BoxDecoration _buildCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      border: Border.all(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
        width: 0.8.r,
      ),
      borderRadius: BorderRadius.circular(16.r),
    );
  }

  /// Builds the recent events section showing DLP-related notifications
  Widget _buildRecentEventsSection(BuildContext context) {
    final notificationsRepository = getIt<NotificationsRepository>();

    return StreamBuilder<List<AppNotification>>(
      stream: notificationsRepository.watchAllNotifications(),
      builder: (context, snapshot) {
        // Filter notifications for this specific device and take most recent 5
        final deviceNotifications = snapshot.hasData
            ? snapshot.data!
                  .where(
                    (notification) =>
                        notification.data.deviceToken ==
                        widget.device.deviceToken,
                  )
                  .take(5)
                  .toList()
            : <AppNotification>[];

        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.r),
          decoration: _buildCardDecoration(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.recentEvents,
                style: AppStyles.f16w600.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 12.h),
              if (deviceNotifications.isEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Center(
                    child: Text(
                      AppStrings.nothingToShow,
                      style: AppStyles.f14w400.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: deviceNotifications.length,
                  separatorBuilder: (context, index) => SizedBox(height: 8.h),
                  itemBuilder: (context, index) {
                    return _RecentEventItem(
                      notification: deviceNotifications[index],
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}
