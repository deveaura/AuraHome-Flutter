part of '../pages/home_page.dart';

class _DeviceCard extends StatelessWidget {
  final Device device;
  final _ViewMode viewMode;

  const _DeviceCard({required this.device, required this.viewMode});

  @override
  Widget build(BuildContext context) {
    if (viewMode == _ViewMode.grid) {
      return _buildGridTile(context);
    } else {
      return _buildListTile(context);
    }
  }

  void onTap(BuildContext context) {
    final hasActiveSubscription = context.read<SessionCubit>().state.maybeWhen(
      authenticated: (_, hasActiveSubscription) => hasActiveSubscription,
      orElse: () => false,
    );

    if (!hasActiveSubscription) {
      // Navigate to subscription page (index 2 in PageView)
      context.read<HubCubit>().navigateToPage(2);
      return;
    }

    context.goNamed(AppRoutes.deviceDetails, extra: device);
  }

  GridTile _buildGridTile(BuildContext context) {
    return GridTile(
      child: Material(
        clipBehavior: Clip.hardEdge,
        color: Theme.of(context).colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: BorderSide(
            strokeAlign: BorderSide.strokeAlignInside,
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            width: 1.w,
          ),
        ),
        child: InkWell(
          onTap: () => onTap(context),
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildDeviceIcon(context),
                SizedBox(height: 12.h),
                _buildDeviceTitle(context),
                Spacer(),
                _buildDeviceSubtitle(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  ListTile _buildListTile(BuildContext context) {
    return ListTile(
      onTap: () => onTap(context),
      contentPadding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
      dense: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: BorderSide(
          strokeAlign: BorderSide.strokeAlignInside,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          width: 1.w,
        ),
      ),
      leading: _buildDeviceIcon(context),
      title: _buildDeviceTitle(context),
      subtitle: _buildDeviceSubtitle(context),
      trailing: _buildTrailingIcon(context),
    );
  }

  Widget _buildDeviceIcon(BuildContext context) {
    return Skeleton.leaf(
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: FittedBox(
          fit: BoxFit.cover,
          child: Icon(
            device.type.icon,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  Widget _buildDeviceTitle(BuildContext context) {
    return Text(
      device.location,
      maxLines: (viewMode == _ViewMode.list) ? 1 : 2,
      overflow: TextOverflow.ellipsis,
      style: AppStyles.f16w600.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Widget _buildDeviceSubtitle(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        device.type.fullName,
        style: AppStyles.f12w400.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.8),
        ),
      ),
    );
  }

  Widget _buildTrailingIcon(BuildContext context) {
    return Skeleton.keep(
      child: Icon(
        Icons.chevron_right,
        size: 24.sp,
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
      ),
    );
  }
}
