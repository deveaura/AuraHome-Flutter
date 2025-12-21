part of 'device_page.dart';

class TEPView extends StatefulWidget {
  final Device device;
  final void Function(String)? onLocationUpdated;

  const TEPView({super.key, required this.device, this.onLocationUpdated});

  @override
  State<TEPView> createState() => _TEPViewState();
}

class _TEPViewState extends State<TEPView> {
  bool _isDetectionActive = true;
  double _sensitivity = 70.0;
  final TextEditingController _wakeWordController = TextEditingController(
    text: 'Emergency',
  );

  @override
  void dispose() {
    _wakeWordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 24.h),
          _buildVoiceDetectionCard(context),
          SizedBox(height: 16.h),
          _buildWakeWordConfigCard(context),
          SizedBox(height: 16.h),
          _buildDetectionSensitivityCard(context),
          SizedBox(height: 16.h),
          _buildManualEmergencyAlertCard(context),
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

  /// Builds the voice detection card with status and toggle
  Widget _buildVoiceDetectionCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: _buildCardDecoration(context),
      child: Column(
        children: [
          _buildVoiceDetectionStatus(context),
          SizedBox(height: 40.h),
          _buildDetectionToggle(context),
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

  /// Builds the detection active toggle with status indicator
  Widget _buildDetectionToggle(BuildContext context) {
    return Container(
      height: 44.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildDetectionActiveIndicator(context),
          _buildToggleSwitch(context),
        ],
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
          AppStrings.detectionActive,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  /// Builds the toggle switch for detection on/off
  Widget _buildToggleSwitch(BuildContext context) {
    return Switch(
      value: _isDetectionActive,
      onChanged: (value) {
        setState(() {
          _isDetectionActive = value;
        });
      },
      activeThumbColor: Theme.of(context).colorScheme.surface,
      activeTrackColor: Theme.of(context).colorScheme.onSurface,
      inactiveThumbColor: Theme.of(context).colorScheme.surface,
      inactiveTrackColor: Theme.of(
        context,
      ).colorScheme.onSurface.withValues(alpha: 0.3),
    );
  }

  /// Builds the wake word configuration card
  Widget _buildWakeWordConfigCard(BuildContext context) {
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
  }

  /// Builds the detection sensitivity card with slider and warning
  Widget _buildDetectionSensitivityCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: _buildCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.detectionSensitivity,
            style: AppStyles.f18w600.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 40.h),
          _buildSensitivitySlider(context),
          SizedBox(height: 16.h),
          _buildSensitivityWarning(context),
        ],
      ),
    );
  }

  /// Builds the microphone sensitivity slider with labels
  Widget _buildSensitivitySlider(BuildContext context) {
    return Column(
      children: [
        _buildSensitivityHeader(context),
        SizedBox(height: 8.h),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: Theme.of(context).colorScheme.onSurface,
            inactiveTrackColor: Theme.of(
              context,
            ).colorScheme.surface.withValues(alpha: 0.5),
            thumbColor: Theme.of(context).colorScheme.secondary,
            overlayColor: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            trackHeight: 16.h,
          ),
          child: Slider(
            value: _sensitivity,
            min: 0,
            max: 100,
            onChanged: (value) {
              setState(() {
                _sensitivity = value;
              });
            },
          ),
        ),
        SizedBox(height: 8.h),
        _buildSensitivityLabels(context),
      ],
    );
  }

  /// Builds the sensitivity header with label and percentage value
  Widget _buildSensitivityHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          AppStrings.microphoneSensitivity,
          style: AppStyles.f14w500.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        Text(
          '${_sensitivity.round()}%',
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  /// Builds the sensitivity slider labels (less/more sensitive)
  Widget _buildSensitivityLabels(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          AppStrings.lessSensitive,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
        Text(
          AppStrings.moreSensitive,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }

  /// Builds the sensitivity warning alert box
  Widget _buildSensitivityWarning(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.alertAmberColor.withValues(alpha: 0.05),
        border: Border.all(
          color: AppColors.alertAmberColor.withValues(alpha: 0.2),
          width: 0.8.r,
        ),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            LucideIcons.triangleAlert,
            size: 16.sp,
            color: AppColors.alertAmberColor,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              AppStrings.sensitivityWarning,
              style: AppStyles.f14w400.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ),
        ],
      ),
    );
  }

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
    return SizedBox(
      width: double.infinity,
      height: 48.h,
      child: ElevatedButton.icon(
        onPressed: () {
          // TODO: Implement emergency alert functionality
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.signalRedColor.withValues(alpha: 0.6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6.r),
          ),
        ),
        icon: Icon(LucideIcons.triangleAlert, size: 16.sp, color: Colors.white),
        label: Text(
          AppStrings.sendEmergencyAlert,
          style: AppStyles.f14w500.copyWith(color: Colors.white),
        ),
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
