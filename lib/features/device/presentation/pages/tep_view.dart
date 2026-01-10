part of 'device_page.dart';

class TEPView extends StatefulWidget {
  final Device device;
  final void Function(String)? onLocationUpdated;

  const TEPView({super.key, required this.device, this.onLocationUpdated});

  @override
  State<TEPView> createState() => _TEPViewState();
}

class _TEPViewState extends State<TEPView> {
  final TextEditingController _wakeWordController = TextEditingController(
    text: 'Emergency',
  );
  final ValueNotifier<int> _coolDownSeconds = ValueNotifier<int>(0);
  Timer? _coolDownTimer;

  @override
  void dispose() {
    _wakeWordController.dispose();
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
                _buildVoiceDetectionCard(context),
                SizedBox(height: 16.h),
                // _buildWakeWordConfigCard(context),
                // SizedBox(height: 16.h),
                _buildManualEmergencyAlertCard(context),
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

  /// Builds the voice detection card with status and toggle
  Widget _buildVoiceDetectionCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: _buildCardDecoration(context),
      child: Column(
        children: [
          _buildVoiceDetectionStatus(context),
          // SizedBox(height: 40.h),
          // _buildDetectionToggle(context),
        ],
      ),
    );
  }

  /// Builds the voice detection status section with title and icon
  Widget _buildVoiceDetectionStatus(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [_buildVoiceStatusText(context), _buildMicrophoneIcon(context)],
    );
  }

  /// Builds the status text showing voice detection title and listening state
  Widget _buildVoiceStatusText(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.voiceDetection,
          style: AppStyles.f18w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 4.h),
        _buildDetectionActiveIndicator(context),
      ],
    );
  }

  /// Builds the circular microphone icon with green background
  Widget _buildMicrophoneIcon(BuildContext context) {
    return Container(
      width: 64.w,
      height: 64.w,
      decoration: BoxDecoration(
        color: AppColors.safeGreenColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Icon(
        LucideIcons.mic,
        color: AppColors.safeGreenColor,
        size: 32.sp,
      ),
    );
  }

  /// Builds the detection active text with green indicator dot
  Widget _buildDetectionActiveIndicator(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 9.w,
          height: 9.w,
          decoration: BoxDecoration(
            color: AppColors.safeGreenColor,
            borderRadius: BorderRadius.circular(100.r),
          ),
        ),
        SizedBox(width: 7.w),
        Text(
          AppStrings.listeningForWakeWord,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }

  /// Builds the wake word configuration card
  /* Widget _buildWakeWordConfigCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: _buildCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.wakeWordConfiguration,
            style: AppStyles.f18w600.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 40.h),
          _buildWakeWordInput(context),
          SizedBox(height: 16.h),
          _buildTestWakeWordSection(context),
        ],
      ),
    );
  }

  /// Builds the wake word input section with label and text field
  Widget _buildWakeWordInput(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.wakeWord,
          style: AppStyles.f14w500.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 8.h),
        TextField(
          controller: _wakeWordController,
          decoration: InputDecoration(
            filled: true,
            fillColor: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.05),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.r),
              borderSide: BorderSide(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.1),
                width: 0.8.r,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.r),
              borderSide: BorderSide(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.1),
                width: 0.8.r,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.r),
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.onSurface,
                width: 0.8.r,
              ),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 4.h,
            ),
          ),
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          AppStrings.chooseEasyWakeWord,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }

  /// Builds the test wake word section with description and button
  Widget _buildTestWakeWordSection(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 12.h, left: 12.w, right: 12.w),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.testWakeWordDescription,
            style: AppStyles.f14w400.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          SizedBox(height: 12.h),
          _buildTestWakeWordButton(context),
        ],
      ),
    );
  }

  /// Builds the test wake word button
  Widget _buildTestWakeWordButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 36.h,
      child: OutlinedButton.icon(
        onPressed: () {
          // TODO: Implement wake word testing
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
        icon: Icon(
          LucideIcons.volume2,
          size: 16.sp,
          color: Theme.of(context).colorScheme.onSurface,
        ),
        label: Text(
          AppStrings.testWakeWord,
          style: AppStyles.f14w500.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  } */

  /// Builds the manual emergency alert card with red styling
  Widget _buildManualEmergencyAlertCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: AppColors.signalRedColor.withValues(alpha: 0.05),
        border: Border.all(
          color: AppColors.signalRedColor.withValues(alpha: 0.2),
          width: 0.8.r,
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.manualEmergencyAlert,
            style: AppStyles.f18w600.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 32.h),
          Text(
            AppStrings.sendEmergencyAlertDescription,
            style: AppStyles.f14w400.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          SizedBox(height: 32.h),
          _buildEmergencyAlertButton(context),
        ],
      ),
    );
  }

  /// Builds the send emergency alert button
  Widget _buildEmergencyAlertButton(BuildContext context) {
    // Find the emergency alert control
    final emergencyControl = widget.device.controls.firstWhere(
      (control) => control.type == 'emergency' || control.type == 'alert',
      orElse: () => widget.device.controls.first,
    );

    return SizedBox(
      width: double.infinity,
      height: 48.h,
      child: ValueListenableBuilder<int>(
        valueListenable: _coolDownSeconds,
        builder: (context, coolDown, child) {
          final isOnCoolDown = coolDown > 0;

          return ElevatedButton.icon(
            onPressed: isOnCoolDown
                ? null
                : () {
                    // Start cooldown immediately when button is pressed
                    _startCoolDown();
                    final cubit = context.read<DeviceCubit>();
                    cubit.sendControlCommand(
                      mqttTopic: emergencyControl.mqttTopic,
                      controlId: emergencyControl.controlId,
                      controlType: emergencyControl.type,
                      command: 'start',
                    );
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: isOnCoolDown
                  ? AppColors.signalRedColor.withValues(alpha: 0.3)
                  : AppColors.signalRedColor.withValues(alpha: 0.6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6.r),
              ),
            ),
            icon: Icon(
              LucideIcons.triangleAlert,
              size: 16.sp,
              color: Colors.white,
            ),
            label: Text(
              isOnCoolDown
                  ? '${AppStrings.sendEmergencyAlert} (${coolDown}s)'
                  : AppStrings.sendEmergencyAlert,
              style: AppStyles.f14w500.copyWith(color: Colors.white),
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

  /// Builds the recent events section showing TEP-related notifications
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
