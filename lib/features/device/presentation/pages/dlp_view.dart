part of 'device_page.dart';

class DLPView extends StatefulWidget {
  final Device device;
  final void Function(String)? onLocationUpdated;

  const DLPView({super.key, required this.device, this.onLocationUpdated});

  @override
  State<DLPView> createState() => _DLPViewState();
}

class _DLPViewState extends State<DLPView> {
  bool _isLocked = true;

  @override
  Widget build(BuildContext context) {
    return BlocListener<DeviceCubit, DeviceState>(
      listener: (context, state) {
        state.maybeWhen(
          controlCommandSent: () {
            // Toggle lock state after successful command
            setState(() {
              _isLocked = !_isLocked;
            });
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
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 24.h),
            _buildDoorLockCard(context),
            SizedBox(height: 16.h),
            _DeviceLocationWidget(
              deviceId: widget.device.id,
              initialLocation: widget.device.location,
              onLocationUpdated: widget.onLocationUpdated,
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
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
          _buildDoorLockStatus(context, _isLocked),
          SizedBox(height: 40.h),
          _buildDoorLockButton(context, _isLocked),
        ],
      ),
    );
  }

  /// Builds the door lock status section with title, status text and icon
  Widget _buildDoorLockStatus(BuildContext context, bool isLocked) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatusText(context, isLocked),
        _buildLockIcon(context, isLocked),
      ],
    );
  }

  /// Builds the status text section showing door lock title and locked/unlocked state
  Widget _buildStatusText(BuildContext context, bool isLocked) {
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
          isLocked ? AppStrings.locked : AppStrings.unlocked,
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
  Widget _buildLockIcon(BuildContext context, bool isLocked) {
    return Container(
      width: 64.w,
      height: 64.w,
      decoration: BoxDecoration(
        color: AppColors.safeGreenColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Icon(
        isLocked ? LucideIcons.lock : LucideIcons.lockOpen,
        color: AppColors.safeGreenColor,
        size: 32.sp,
      ),
    );
  }

  /// Builds the unlock/lock door button
  Widget _buildDoorLockButton(BuildContext context, bool isLocked) {
    // Find the door lock control
    final doorLockControl = widget.device.controls.firstWhere(
      (control) => control.type == 'lock',
      orElse: () => widget.device.controls.first,
    );

    return SizedBox(
      width: double.infinity,
      height: 48.h,
      child: OutlinedButton(
        onPressed: () {
          final cubit = context.read<DeviceCubit>();
          cubit.sendControlCommand(
            mqttTopic: doorLockControl.mqttTopic,
            controlId: doorLockControl.controlId,
            controlType: doorLockControl.type,
            command: {'action': isLocked ? 'unlock' : 'lock'},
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
          isLocked ? AppStrings.unlockDoor : AppStrings.lockDoor,
          style: AppStyles.f14w500.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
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
