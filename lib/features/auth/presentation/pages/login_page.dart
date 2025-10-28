import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_preferences.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../core/dependencies/injection_container.dart';
import '../../../../shared/presentation/widgets/app_toast.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/auth_elevated_button.dart';
import '../widgets/auth_text_form_field.dart';

part '../widgets/login_form.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  children: [
                    26.verticalSpace,
                    _buildLogo(),
                    8.verticalSpace,
                    _buildTitle(context),
                    32.verticalSpace,
                    _LoginForm(),
                  ],
                ),
              ),
              10.verticalSpace,
              _buildLoginIllustration(context),
              20.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoginIllustration(BuildContext context) {
    return Image.asset(RasterAsset.appLogoLight, fit: BoxFit.cover);
  }

  Stack _buildLogo() {
    return Stack(
      children: [
        Center(
          child: ImageFiltered(
            imageFilter: ui.ImageFilter.blur(sigmaX: 27.w, sigmaY: 27.h),
            child: Image.asset(
              RasterAsset.appLogoLight,
              width: 160.w,
              height: 130.h,
            ),
          ),
        ),
        Center(
          child: Padding(
            padding: EdgeInsets.only(bottom: 6.h),
            child: Image.asset(
              RasterAsset.appLogoLight,
              width: 160.w,
              height: 130.h,
            ),
          ),
        ),
      ],
    );
  }

  Text _buildTitle(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: '${AppStrings.startLearningWith.tr()} ',
        style: AppStyles.f24w700.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
        children: [
          TextSpan(
            text: AppStrings.byParents.tr(),
            style: AppStyles.f24w900.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
