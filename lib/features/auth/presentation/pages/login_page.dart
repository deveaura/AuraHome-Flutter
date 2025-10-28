import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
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
  LoginPage({super.key});

  final _formKey = GlobalKey<FormBuilderState>();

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
                    35.verticalSpace,
                    _buildLogo(),
                    60.verticalSpace,
                    _buildTitle(context),
                    32.verticalSpace,
                    _buildDisclaimerText(context),
                    22.verticalSpace,
                    _LoginForm(
                      formKey: _formKey,
                      onLoginButtonPressed: () =>
                          _onLoginButtonPressed(context),
                    ),
                    12.verticalSpace,
                    _buildForgotPasswordTextButton(context),
                    24.verticalSpace,
                    _buildLoginButton(context),
                    35.verticalSpace,
                    _buildDontHaveAccountText(context),
                    5.verticalSpace,
                    _buildContactAdministratorTextButton(context),
                    24.verticalSpace,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Center(
      child: Padding(
        padding: EdgeInsets.only(bottom: 6.h),
        child: SvgPicture.asset(
          VectorAsset.fullVerticalAppLogoLight,
          height: 120.h,
        ),
      ),
    );
  }

  Text _buildTitle(BuildContext context) {
    return Text(
      AppStrings.loginSlogan,
      style: AppStyles.f24w600.copyWith(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
      ),
    ).tr();
  }

  Container _buildDisclaimerText(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.04),
        border: Border.all(
          width: 1.r,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
        ),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        spacing: 6.w,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 2.h),
            child: Icon(
              LucideIcons.shield,
              size: 16.r,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          Expanded(
            child: Text(
              AppStrings.loginDisclaimer,
              style: AppStyles.f14w400.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ).tr(),
          ),
        ],
      ),
    );
  }

  Widget _buildForgotPasswordTextButton(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: TextButton(
        onPressed: () {},
        style: TextButton.styleFrom(
          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          alignment: AlignmentDirectional.centerStart,
        ),
        child: Text(
          AppStrings.forgotPassword,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ).tr(),
      ),
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      builder: (context, state) {
        return AuthElevatedButton(
          onPressed: () => _onLoginButtonPressed(context),
          text: AppStrings.login.tr(),
          textStyle: AppStyles.f14w500.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          buttonColor: Theme.of(context).colorScheme.primary,
          isLoading: state.maybeWhen(
            authLoading: () => true,
            orElse: () => false,
          ),
        );
      },
      listener: (context, state) {
        state.maybeWhen(
          authError: (message) {
            AppToast.show(
              context: context,
              type: AppToastType.error,
              description: message,
            );
          },
          authenticated: (_) async {
            await getIt<SharedPreferencesWithCache>().setBool(
              AppPreferences.shouldRedirectToHome,
              true,
            );
            if (!context.mounted) return;
            context.goNamed(AppRoutes.home);
          },
          orElse: () {},
        );
      },
    );
  }

  void _onLoginButtonPressed(BuildContext context) {
    final isSuccess = _formKey.currentState?.saveAndValidate();
    if (isSuccess != true) return;
    final formValues = _formKey.currentState!.value;
    final email = formValues[AppStrings.email] as String;
    final password = formValues[AppStrings.password] as String;
    context.read<AuthCubit>().login(email: email, password: password);
  }

  Text _buildDontHaveAccountText(BuildContext context) {
    return Text(
      AppStrings.dontHaveAccount,
      style: AppStyles.f14w400.copyWith(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
      ),
    ).tr();
  }

  Widget _buildContactAdministratorTextButton(BuildContext context) {
    return TextButton(
      onPressed: () {},
      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(
        AppStrings.contactAdministrator,
        style: AppStyles.f14w500.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ).tr(),
    );
  }
}
