part of 'device_page.dart';

/// A stateful widget that allows users to view and update a device's location.
///
/// Displays the current location in an editable text field with an update button
/// that becomes enabled when changes are made. Integrates with [DeviceCubit] to
/// handle location updates and shows appropriate success/error feedback.
class _DeviceLocationWidget extends StatefulWidget {
  final int deviceId;
  final String initialLocation;
  final void Function(String)? onLocationUpdated;

  const _DeviceLocationWidget({
    required this.deviceId,
    required this.initialLocation,
    this.onLocationUpdated,
  });

  @override
  State<_DeviceLocationWidget> createState() => _DeviceLocationWidgetState();
}

class _DeviceLocationWidgetState extends State<_DeviceLocationWidget> {
  late final TextEditingController _locationController;
  late final FocusNode _focusNode;
  late String _currentLocation;

  @override
  void initState() {
    super.initState();
    _currentLocation = widget.initialLocation;
    _locationController = TextEditingController(text: _currentLocation);
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _locationController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  /// Returns true if the text field has valid changes compared to initial location
  bool get _hasChanges =>
      _locationController.text.trim() != _currentLocation &&
      _locationController.text.trim().isNotEmpty;

  /// Triggers the location update via DeviceCubit if there are valid changes
  void _updateLocation() {
    if (!_hasChanges) return;

    _focusNode.unfocus();
    context.read<DeviceCubit>().modifyDeviceLocation(
      widget.deviceId,
      _locationController.text.trim(),
    );
  }

  /// Shows success feedback when location is updated successfully
  void _showSuccessFeedback(BuildContext context) {
    // Update the current location reference after successful update
    final newLocation = _locationController.text.trim();
    setState(() {
      _currentLocation = newLocation;
    });

    // Notify parent widget about the location update
    widget.onLocationUpdated?.call(newLocation);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppStrings.success),
        backgroundColor: AppColors.safeGreenColor,
      ),
    );
  }

  /// Shows error feedback when location update fails
  void _showErrorFeedback(BuildContext context, String error) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(error), backgroundColor: AppColors.signalRedColor),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DeviceCubit, DeviceState>(
      listener: _handleStateChanges,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(24.w),
        decoration: _buildCardDecoration(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            SizedBox(height: 20.h),
            _buildInputRow(context),
          ],
        ),
      ),
    );
  }

  /// Handles state changes from DeviceCubit and shows appropriate feedback
  void _handleStateChanges(BuildContext context, DeviceState state) {
    state.maybeWhen(
      updatedLocation: () => _showSuccessFeedback(context),
      errorUpdatingLocation: (error) => _showErrorFeedback(context, error),
      orElse: () {},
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

  /// Builds the header section with title and description
  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.deviceLocation,
          style: AppStyles.f18w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          AppStrings.customizeDeviceLocationDescription,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }

  /// Builds the input row containing text field and update button
  Widget _buildInputRow(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        final isUpdating = _isUpdating(state);

        return Row(
          children: [
            Expanded(child: _buildTextField(context, isUpdating)),
            SizedBox(width: 10.w),
            _buildUpdateButton(context, isUpdating),
          ],
        );
      },
    );
  }

  /// Checks if the cubit is currently updating the location
  bool _isUpdating(DeviceState state) {
    return state.maybeWhen(updatingLocation: () => true, orElse: () => false);
  }

  /// Builds the text field for editing device location
  Widget _buildTextField(BuildContext context, bool isUpdating) {
    return Skeleton.leaf(
      child: TextField(
        controller: _locationController,
        focusNode: _focusNode,
        enabled: !isUpdating,
        onChanged: (_) => setState(() {}),
        onSubmitted: (_) => _updateLocation(),
        style: AppStyles.f14w400.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
        cursorColor: Theme.of(context).colorScheme.secondary,
        decoration: _buildTextFieldDecoration(context),
      ),
    );
  }

  /// Builds the input decoration for the text field
  InputDecoration _buildTextFieldDecoration(BuildContext context) {
    final borderRadius = BorderRadius.circular(6.r);
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return InputDecoration(
      isDense: true,
      contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      filled: true,
      fillColor: onSurface.withValues(alpha: 0.05),
      border: _buildBorder(borderRadius, onSurface.withValues(alpha: 0.1)),
      enabledBorder: _buildBorder(
        borderRadius,
        onSurface.withValues(alpha: 0.1),
      ),
      focusedBorder: _buildBorder(
        borderRadius,
        Theme.of(context).colorScheme.primary,
        width: 1.r,
      ),
      disabledBorder: _buildBorder(
        borderRadius,
        onSurface.withValues(alpha: 0.05),
      ),
    );
  }

  /// Helper method to build outline input border
  OutlineInputBorder _buildBorder(
    BorderRadius borderRadius,
    Color color, {
    double? width,
  }) {
    return OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(color: color, width: width ?? 0.8.r),
    );
  }

  /// Builds the update button with loading state
  Widget _buildUpdateButton(BuildContext context, bool isUpdating) {
    final isEnabled = _hasChanges && !isUpdating;

    return Skeleton.leaf(
      child: GestureDetector(
        onTap: isEnabled ? _updateLocation : null,
        child: Container(
          height: 36.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          decoration: _buildButtonDecoration(context, isEnabled),
          child: Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Opacity(
                  opacity: isUpdating ? 0.0 : 1.0,
                  child: _buildButtonText(context),
                ),
                if (isUpdating) _buildLoadingIndicator(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Builds the button container decoration
  BoxDecoration _buildButtonDecoration(BuildContext context, bool isEnabled) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return BoxDecoration(
      color: isEnabled ? onSurface : onSurface.withValues(alpha: 0.5),
      borderRadius: BorderRadius.circular(6.r),
    );
  }

  /// Builds the loading indicator shown during update
  Widget _buildLoadingIndicator(BuildContext context) {
    return SizedBox(
      width: 20.w,
      height: 20.h,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation<Color>(
          Theme.of(context).colorScheme.surface,
        ),
      ),
    );
  }

  /// Builds the button text
  Widget _buildButtonText(BuildContext context) {
    return Text(
      AppStrings.update,
      style: AppStyles.f14w500.copyWith(
        color: Theme.of(context).colorScheme.surface,
      ),
    );
  }
}
