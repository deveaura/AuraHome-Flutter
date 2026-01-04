import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../shared/presentation/cubit/session/session_cubit.dart';
import '../../../../shared/presentation/widgets/custom_error_widget.dart';
import '../../../hub/presentation/cubit/hub_cubit.dart';
import '../../domain/entities/device.dart';
import '../cubit/home_cubit.dart';
import '../mocks/mock_devices.dart';

part '../widgets/device_card.dart';
part '../widgets/devices_section.dart';
part '../widgets/home_header.dart';

enum _ViewMode { list, grid }

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final ValueNotifier<_ViewMode> viewMode;

  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().initialize();
    viewMode = ValueNotifier<_ViewMode>(_ViewMode.list);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(24.r).copyWith(bottom: 16.h),
              child: Column(spacing: 16.h, children: [_HomeHeader()]),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: _DevicesSection(viewMode: viewMode),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
