part of '../pages/home_page.dart';

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4.h,
      children: [
        _buildTitleText(context),
        Row(
          spacing: 8.w,
          children: [
            _buildSecureBadge(),
            _buildOnlineDevicesCountText(context),
          ],
        ),
      ],
    );
  }

  Text _buildTitleText(BuildContext context) {
    return Text(
      AppStrings.goodEvening,
      style: AppStyles.f32w700.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Container _buildSecureBadge() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6.8.r),
        border: Border.all(width: 1.r, color: Colors.green),
      ),
      child: Row(
        spacing: 4.sp,
        children: [
          Icon(LucideIcons.shield, size: 12.sp, color: Colors.green),
          Text(
            AppStrings.allSecure,
            style: AppStyles.f12w500.copyWith(color: Colors.green),
          ),
        ],
      ),
    );
  }

  Widget _buildOnlineDevicesCountText(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (_, current) =>
          current.maybeWhen(fetchedDevices: (_) => true, orElse: () => false),
      builder: (context, state) {
        final onlineDevicesCount = state.maybeWhen(
          fetchedDevices: (devices) => devices.length,
          orElse: () => 0,
        );

        return Text(
          "$onlineDevicesCount ${AppStrings.devicesOnline}",
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        );
      },
    );
  }
}
