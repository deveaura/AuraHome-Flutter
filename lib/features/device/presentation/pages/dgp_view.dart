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
  bool _isScheduleEnabled = true;
  bool _isFaceRecognitionScheduleEnabled = true;
  bool _isWeaponDetectionScheduleEnabled = true;
  bool _isMaskDetectionScheduleEnabled = true;

  final TextEditingController _faceStartTimeController =
      TextEditingController();
  final TextEditingController _faceEndTimeController = TextEditingController();
  final TextEditingController _weaponStartTimeController =
      TextEditingController();
  final TextEditingController _weaponEndTimeController =
      TextEditingController();
  final TextEditingController _maskStartTimeController =
      TextEditingController();
  final TextEditingController _maskEndTimeController = TextEditingController();

  @override
  void dispose() {
    _faceStartTimeController.dispose();
    _faceEndTimeController.dispose();
    _weaponStartTimeController.dispose();
    _weaponEndTimeController.dispose();
    _maskStartTimeController.dispose();
    _maskEndTimeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 24.h),
          _buildAiDetectionCard(context),
          SizedBox(height: 16.h),
          _buildDetectionScheduleCard(context),
          SizedBox(height: 16.h),
          _DeviceLocationWidget(
            deviceId: widget.device.id,
            initialLocation: widget.device.location,
            onLocationUpdated: widget.onLocationUpdated,
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }

  /// Builds the AI Detection card with toggle and status list
  Widget _buildAiDetectionCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: _buildCardDecoration(context),
      child: Column(
        children: [
          _buildAiDetectionHeader(context),
          if (_isAiDetectionEnabled) ...[
            SizedBox(height: 40.h),
            _buildDetectionStatusList(context)
                .animate()
                .fadeIn(duration: 300.ms, curve: Curves.easeOut)
                .slideY(begin: -0.2, end: 0, curve: Curves.easeOut),
          ],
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
    return Switch(
      value: _isAiDetectionEnabled,
      onChanged: (value) {
        setState(() {
          _isAiDetectionEnabled = value;
        });
      },
      activeColor: Theme.of(context).colorScheme.surface,
      activeTrackColor: Theme.of(context).colorScheme.onSurface,
      inactiveThumbColor: Theme.of(context).colorScheme.surface,
      inactiveTrackColor: Theme.of(
        context,
      ).colorScheme.onSurface.withValues(alpha: 0.3),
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
            icon: LucideIcons.users,
            label: AppStrings.faceRecognition,
          ),
          SizedBox(height: 12.h),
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
        _buildActiveBadge(context),
      ],
    );
  }

  /// Builds the green "Active" badge
  Widget _buildActiveBadge(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppColors.safeGreenColor.withValues(alpha: 0.1),
        border: Border.all(
          color: AppColors.safeGreenColor.withValues(alpha: 0.2),
          width: 0.8.r,
        ),
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Text(
        AppStrings.active,
        style: AppStyles.f12w500.copyWith(color: AppColors.safeGreenColor),
      ),
    );
  }

  /// Builds the Detection Schedule card with time inputs for each module
  Widget _buildDetectionScheduleCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: _buildCardDecoration(context),
      child: Column(
        children: [
          _buildDetectionScheduleHeader(context),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            child: Column(
              children: [
                if (_isScheduleEnabled) ...[
                  SizedBox(height: 40.h),
                  _buildScheduleContent(context)
                      .animate()
                      .fadeIn(duration: 300.ms, curve: Curves.easeOut)
                      .slideY(begin: -0.2, end: 0, curve: Curves.easeOut),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the Detection Schedule header with title and toggle
  Widget _buildDetectionScheduleHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [_buildScheduleTitle(context), _buildScheduleToggle(context)],
    );
  }

  /// Builds the schedule title and subtitle
  Widget _buildScheduleTitle(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.detectionSchedule,
          style: AppStyles.f18w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          AppStrings.setActiveHoursForAI,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }

  /// Builds the schedule toggle switch
  Widget _buildScheduleToggle(BuildContext context) {
    return Switch(
      value: _isScheduleEnabled,
      onChanged: (value) {
        setState(() {
          _isScheduleEnabled = value;
        });
      },
      activeColor: Theme.of(context).colorScheme.surface,
      activeTrackColor: Theme.of(context).colorScheme.onSurface,
      inactiveThumbColor: Theme.of(context).colorScheme.surface,
      inactiveTrackColor: Theme.of(
        context,
      ).colorScheme.onSurface.withValues(alpha: 0.3),
    );
  }

  /// Builds the schedule content with all modules and info box
  Widget _buildScheduleContent(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 16.h),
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
          _buildScheduleModule(
            context,
            icon: LucideIcons.users,
            label: AppStrings.faceRecognition,
            isEnabled: _isFaceRecognitionScheduleEnabled,
            startTimeController: _faceStartTimeController,
            endTimeController: _faceEndTimeController,
            onToggle: (value) {
              setState(() {
                _isFaceRecognitionScheduleEnabled = value;
              });
            },
          ),
          _buildScheduleDivider(context),
          _buildScheduleModule(
            context,
            icon: LucideIcons.triangleAlert,
            label: AppStrings.weaponDetection,
            isEnabled: _isWeaponDetectionScheduleEnabled,
            startTimeController: _weaponStartTimeController,
            endTimeController: _weaponEndTimeController,
            onToggle: (value) {
              setState(() {
                _isWeaponDetectionScheduleEnabled = value;
              });
            },
          ),
          _buildScheduleDivider(context),
          _buildScheduleModule(
            context,
            icon: LucideIcons.shield,
            label: AppStrings.maskDetection,
            isEnabled: _isMaskDetectionScheduleEnabled,
            startTimeController: _maskStartTimeController,
            endTimeController: _maskEndTimeController,
            onToggle: (value) {
              setState(() {
                _isMaskDetectionScheduleEnabled = value;
              });
            },
          ),
          SizedBox(height: 16.h),
          _buildScheduleInfoBox(context),
        ],
      ),
    );
  }

  /// Builds a single schedule module with icon, label, toggle and time inputs
  Widget _buildScheduleModule(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool isEnabled,
    required TextEditingController startTimeController,
    required TextEditingController endTimeController,
    required ValueChanged<bool> onToggle,
  }) {
    return Column(
      children: [
        Row(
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
                  style: AppStyles.f12w400.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            Switch(
              value: isEnabled,
              onChanged: onToggle,
              activeColor: Theme.of(context).colorScheme.surface,
              activeTrackColor: Theme.of(context).colorScheme.onSurface,
              inactiveThumbColor: Theme.of(context).colorScheme.surface,
              inactiveTrackColor: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.3),
            ),
          ],
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          child: Column(
            children: [
              if (isEnabled) ...[
                SizedBox(height: 12.h),
                _buildTimeInputs(
                      context,
                      startTimeController,
                      endTimeController,
                    )
                    .animate()
                    .fadeIn(duration: 300.ms, curve: Curves.easeOut)
                    .slideY(begin: -0.3, end: 0, curve: Curves.easeOut),
              ],
            ],
          ),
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
    return Padding(
      padding: EdgeInsets.only(left: 24.w),
      child: Row(
        children: [
          Expanded(
            child: _buildTimeInput(
              context,
              AppStrings.startTime,
              startTimeController,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: _buildTimeInput(
              context,
              AppStrings.endTime,
              endTimeController,
            ),
          ),
        ],
      ),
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
        TextField(
          controller: controller,
          readOnly: true,
          onTap: () {
            // TODO: Implement time picker
          },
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
      ],
    );
  }

  /// Builds the divider between schedule modules
  Widget _buildScheduleDivider(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 12.h),
      height: 0.8.h,
      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
    );
  }

  /// Builds the information box at the bottom of schedule card
  Widget _buildScheduleInfoBox(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 12.h, left: 12.w, right: 12.w),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 5.h),
            child: Icon(
              LucideIcons.info,
              size: 12.sp,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: Text(
                AppStrings.aiModulesAutoActivate,
                style: AppStyles.f14w400.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ),
          ),
        ],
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
}
