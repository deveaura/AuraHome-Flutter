part of 'device_page.dart';

class DGPView extends StatefulWidget {
  final Device device;
  final void Function(String)? onLocationUpdated;

  const DGPView({super.key, required this.device, this.onLocationUpdated});

  @override
  State<DGPView> createState() => _DGPViewState();
}

class _DGPViewState extends State<DGPView> {
  bool _isAiDetectionEnabled = true;
  bool _hasSubscribed = false;
  // bool _isScheduleEnabled = true;
  // bool _isFaceRecognitionScheduleEnabled = true;
  // bool _isWeaponDetectionScheduleEnabled = true;
  // bool _isMaskDetectionScheduleEnabled = true;

  final _startTimeController = TextEditingController();
  final _endTimeController = TextEditingController();
  final _pref = getIt.get<SharedPreferencesWithCache>();

  @override
  void initState() {
    super.initState();
    _loadSavedTimes();
    // Don't subscribe immediately - wait for MQTT connection
  }

  void _subscribeToSensors() {
    if (_hasSubscribed) return; // Prevent duplicate subscriptions
    _hasSubscribed = true;

    final cubit = context.read<DeviceCubit>();

    // Subscribe to all sensors for this device
    for (final sensor in widget.device.sensors) {
      cubit.subscribeToSensorTopic(
        mqttTopic: sensor.mqttTopic,
        sensorId: sensor.sensorId,
        sensorType: sensor.type,
        unit: sensor.unit,
      );
    }
  }

  @override
  void dispose() {
    _startTimeController.dispose();
    _endTimeController.dispose();
    super.dispose();
  }

  /// Loads saved time values from SharedPreferences
  void _loadSavedTimes() {
    final startTime = _pref.getInt(
      AppPreferences.dgpStartTime(widget.device.id),
    );
    final endTime = _pref.getInt(AppPreferences.dgpEndTime(widget.device.id));

    if (startTime != null) {
      _startTimeController.text = startTime.toString().padLeft(2, '0');
    }
    if (endTime != null) {
      _endTimeController.text = endTime.toString().padLeft(2, '0');
    }
  }

  /// Saves time values to SharedPreferences
  Future<void> _saveTimes(int startHour, int endHour) async {
    await _pref.setInt(
      AppPreferences.dgpStartTime(widget.device.id),
      startHour,
    );
    await _pref.setInt(AppPreferences.dgpEndTime(widget.device.id), endHour);
  }

  /// Sends time control command to MQTT
  void _sendTimeControl() async {
    print("===== set ======");
    final startText = _startTimeController.text.trim();
    final endText = _endTimeController.text.trim();

    // Validate inputs
    if (startText.isEmpty || endText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppStrings.dgpPleaseSetBothStartAndEndTime,
            style: AppStyles.f14w400.copyWith(color: AppColors.whiteColor),
          ),

          backgroundColor: AppColors.signalRedColor,
        ),
      );
      return;
    }

    final startHour = int.tryParse(startText);
    final endHour = int.tryParse(endText);

    if (startHour == null || endHour == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppStrings.dgpInvalidTimeFormat),
          backgroundColor: AppColors.signalRedColor,
        ),
      );
      return;
    }

    // Calculate hours duration
    int hours;
    if (endHour >= startHour) {
      hours = endHour - startHour;
    } else {
      // Handle wrap around midnight (e.g., 22:00 to 06:00 = 8 hours)
      hours = (24 - startHour) + endHour;
    }

    // Find the time control
    final timeControl = widget.device.controls.firstWhere(
      (control) => control.type == 'time',
      orElse: () => widget.device.controls.first,
    );

    // Build JSON command
    final command = '{"start": $startHour, "hours": $hours}';

    // Save times to SharedPreferences
    await _saveTimes(startHour, endHour);

    if (!mounted) return;

    // Send command via MQTT
    context.read<DeviceCubit>().sendControlCommand(
      mqttTopic: timeControl.mqttTopic,
      controlId: timeControl.controlId,
      controlType: timeControl.type,
      command: command,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppStrings.dgpTimeScheduleSet
              .replaceFirst('{start}', startHour.toString())
              .replaceFirst('{duration}', hours.toString()),
        ),
        backgroundColor: AppColors.safeGreenColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      buildWhen: (previous, current) => current.maybeWhen(
        mqttConnecting: () => true,
        mqttConnected: () => true,
        sensorReadingReceived: (_, _) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        // Check if MQTT is connected
        final isLoading = state.maybeWhen(
          mqttConnecting: () => true,
          mqttConnected: () {
            // Subscribe once MQTT is connected
            if (!_hasSubscribed) {
              _subscribeToSensors();
            }
            // Connection established, no longer loading
            return false;
          },
          orElse: () => false,
        );

        return Skeletonizer(
          enabled: isLoading,
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 24.h),
                _buildAiDetectionCard(context),
                SizedBox(height: 16.h),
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

  /// Builds the AI Detection card with toggle and status list
  Widget _buildAiDetectionCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: DeviceCardDecoration.build(context),
      child: Column(
        children: [
          _buildAiDetectionHeader(context),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            child: Column(
              children: [
                if (_isAiDetectionEnabled) ...[
                  SizedBox(height: 40.h),
                  _buildDetectionStatusList(context)
                      .animate()
                      .fadeIn(duration: 300.ms, curve: Curves.easeOut)
                      .slideY(begin: -0.2, end: 0, curve: Curves.easeOut),
                  SizedBox(height: 24.h),
                  _buildTimeInputs(
                        context,
                        _startTimeController,
                        _endTimeController,
                      )
                      .animate()
                      .fadeIn(duration: 300.ms, curve: Curves.easeOut)
                      .slideY(begin: -0.3, end: 0, curve: Curves.easeOut),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the AI Detection header with title and toggle
  Widget _buildAiDetectionHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildAiDetectionTitle(context),
        _buildAiDetectionToggle(context),
      ],
    );
  }

  /// Builds the AI Detection title and subtitle
  Widget _buildAiDetectionTitle(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.aiDetection,
          style: AppStyles.f18w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          AppStrings.faceAndThreatRecognition,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }

  /// Builds the AI Detection toggle switch
  Widget _buildAiDetectionToggle(BuildContext context) {
    return Skeleton.unite(
      child: Switch(
        value: _isAiDetectionEnabled,
        onChanged: (value) {
          setState(() {
            _isAiDetectionEnabled = value;
          });
        },
        activeThumbColor: Theme.of(context).colorScheme.surface,
        activeTrackColor: Theme.of(context).colorScheme.onSurface,
        inactiveThumbColor: Theme.of(context).colorScheme.surface,
        inactiveTrackColor: Theme.of(
          context,
        ).colorScheme.onSurface.withValues(alpha: 0.3),
      ),
    );
  }

  /// Builds the detection status list showing all AI modules
  Widget _buildDetectionStatusList(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 12.h),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            width: 0.8.r,
          ),
        ),
      ),
      child: Column(
        children: [
          _buildDetectionStatusItem(
            context,
            icon: LucideIcons.triangleAlert,
            label: AppStrings.weaponDetection,
          ),
          SizedBox(height: 12.h),
          _buildDetectionStatusItem(
            context,
            icon: LucideIcons.shield,
            label: AppStrings.maskDetection,
          ),
        ],
      ),
    );
  }

  /// Builds a single detection status item with icon, label and active badge
  Widget _buildDetectionStatusItem(
    BuildContext context, {
    required IconData icon,
    required String label,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: 16.sp,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            SizedBox(width: 8.w),
            Text(
              label,
              style: AppStyles.f14w400.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ),
        StatusBadge(
          text: AppStrings.active,
          backgroundColor: AppColors.safeGreenColor,
          textColor: AppColors.safeGreenColor,
        ),
      ],
    );
  }

  /// Builds the start time and end time input fields
  Widget _buildTimeInputs(
    BuildContext context,
    TextEditingController startTimeController,
    TextEditingController endTimeController,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: _buildTimeInput(
            context,
            AppStrings.startTime,
            _startTimeController,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _buildTimeInput(
            context,
            AppStrings.endTime,
            _endTimeController,
          ),
        ),
        SizedBox(width: 12.w),
        ElevatedButton(
          onPressed: _sendTimeControl,
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.onSurface,
            foregroundColor: Theme.of(context).colorScheme.surface,
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6.r),
            ),
          ),
          child: Text(AppStrings.dgpSet, style: AppStyles.f14w500),
        ),
      ],
    );
  }

  /// Shows a dialog to pick hour (0-23) and returns the selected hour
  Future<int?> _showHourPicker(BuildContext context) async {
    final hourController = TextEditingController();

    return showDialog<int>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            'Select Hour',
            style: AppStyles.f18w600.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter hour in 24-hour format (0-23)',
                style: AppStyles.f14w400.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
              SizedBox(height: 16.h),
              TextField(
                controller: hourController,
                keyboardType: TextInputType.number,
                autofocus: true,
                style: AppStyles.f14w400.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                cursorColor: Theme.of(context).colorScheme.secondary,
                decoration: InputDecoration(
                  hintText: '0-23',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                onSubmitted: (value) {
                  final hour = int.tryParse(value);
                  if (hour != null && hour >= 0 && hour <= 23) {
                    Navigator.of(dialogContext).pop(hour);
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              style: TextButton.styleFrom(
                shape: StadiumBorder(),
                backgroundColor: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.2),
                foregroundColor: Theme.of(context).colorScheme.secondary,
              ),
              child: Text(AppStrings.cancel),
            ),
            TextButton(
              onPressed: () {
                final hour = int.tryParse(hourController.text);
                if (hour != null && hour >= 0 && hour <= 23) {
                  Navigator.of(dialogContext).pop(hour);
                }
              },
              style: TextButton.styleFrom(
                shape: StadiumBorder(),
                backgroundColor: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.2),
                foregroundColor: Theme.of(context).colorScheme.secondary,
              ),
              child: Text(AppStrings.ok),
            ),
          ],
        );
      },
    );
  }

  /// Builds a single time input field
  Widget _buildTimeInput(
    BuildContext context,
    String label,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppStyles.f14w500.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 4.h),
        Skeleton.unite(
          child: TextField(
            controller: controller,
            readOnly: true,
            onTap: () async {
              final pickedHour = await _showHourPicker(context);

              if (pickedHour != null) {
                controller.text = pickedHour.toString().padLeft(2, '0');
              }
            },
            decoration: InputDecoration(
              filled: true,
              fillColor: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.05),
              hintText: AppStrings.dgpHourHint,
              hintStyle: AppStyles.f14w400.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.4),
              ),
              suffixIcon: Icon(
                LucideIcons.clock,
                size: 16.sp,
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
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
                vertical: 8.h,
              ),
              isDense: true,
            ),
            style: AppStyles.f14w400.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ),
      ],
    );
  }

  /// Builds the recent events section showing DGP-related notifications
  Widget _buildRecentEventsSection(BuildContext context) {
    return RecentEventsSection(device: widget.device);
  }
}
