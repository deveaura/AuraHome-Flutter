import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/dependencies/injection_container.dart';
import '../../../../shared/presentation/cubit/session/session_cubit.dart';
import '../../../../shared/presentation/cubit/theme/theme_cubit.dart';
import '../../../../shared/presentation/widgets/app_toast.dart';
import '../cubit/splash_cubit.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SplashCubit>()..checkServerHealth(),
      child: BlocListener<SplashCubit, SplashState>(
        listener: (context, state) {
          state.maybeWhen(
            checkedServerHealth: () {
              final isLoggedIn = context.read<SessionCubit>().state.maybeWhen(
                orElse: () => false,
                authenticated: (_, _) => true,
              );
              if (isLoggedIn) {
                context.read<SplashCubit>().checkSubscriptionStatus();
              } else {
                context.goNamed(AppRoutes.login);
              }
            },

            checkedSubscription: (hasSubscription) {
              context.read<SessionCubit>().updateSubscriptionStatus(
                hasSubscription,
              );
              context.goNamed(AppRoutes.home);
            },

            error: (message) => AppToast.show(
              context: context,
              type: AppToastType.error,
              description: message,
            ),

            orElse: () {},
          );
        },
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          body: Stack(
            alignment: Alignment.center,
            children: [
              Center(
                child: _buildLogo()
                    .animate(delay: 1.seconds)
                    .fadeIn(duration: 500.ms)
                    .blurXY(begin: 30, end: 0, duration: 500.ms),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final isDarkMode = state.themeMode == ThemeMode.dark;
        return Image.asset(
          isDarkMode
              ? RasterAsset.fullAppLogoDark
              : RasterAsset.fullAppLogoLight,
          height: 55.h,
        );
      },
    );
  }
}
