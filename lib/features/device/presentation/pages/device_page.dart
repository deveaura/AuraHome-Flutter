import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_styles.dart';
import '../../../home/domain/entities/device.dart';

part 'dgp_view.dart';
part 'dlp_view.dart';
part 'gtp_view.dart';
part 'tep_view.dart';

class DevicePage extends StatelessWidget {
  final Device device;

  const DevicePage({super.key, required this.device});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: device.type.when(
            dgp: () => DGPView(),
            dlp: () => DLPView(),
            gtp: () => GTPView(),
            tep: () => TEPView(),
          ),
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      centerTitle: true,
      actionsPadding: EdgeInsetsDirectional.only(end: 16.w),
      title: Text(
        device.location,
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
          onPressed: () {},
          style: IconButton.styleFrom(
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            padding: EdgeInsets.all(8.r),
            minimumSize: Size.zero,
          ),
          icon: Icon(
            LucideIcons.ellipsisVertical,
            color: Theme.of(context).colorScheme.onSurface,
            size: 24.sp,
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
