import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_styles.dart';

part '../widgets/devices_section.dart';
part '../widgets/home_app_bar.dart';
part '../widgets/home_header.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(24.r).copyWith(bottom: 16.r),
              child: Column(
                spacing: 16.h,
                children: [_HomeAppBar(), _HomeHeader(onlineDevicesCount: 4)],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: _DevicesSection(),
            ),
          ],
        ),
      ),
    );
  }
}
