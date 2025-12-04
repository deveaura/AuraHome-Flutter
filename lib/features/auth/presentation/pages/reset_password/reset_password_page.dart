import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../../core/constants/app_routes.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_styles.dart';
import '../../../../../shared/presentation/widgets/app_toast.dart';
import '../../cubit/forgot_password/forgot_password_cubit.dart';
import '../../widgets/auth_elevated_button.dart';
import '../../widgets/auth_text_form_field.dart';

part 'reset_password_view.dart';

class ResetPasswordPage extends StatelessWidget {
  final ForgotPasswordCubit? _cubit;

  const ResetPasswordPage({super.key, ForgotPasswordCubit? cubit})
    : _cubit = cubit;

  @override
  Widget build(BuildContext context) {
    if (_cubit == null) {
      // If no cubit provided, redirect to forgot password
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.goNamed(AppRoutes.forgotPassword);
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: SafeArea(
        child: BlocProvider.value(
          value: _cubit,
          child: BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
            listener: (context, state) {
              state.maybeWhen(
                error: (message) => AppToast.show(
                  context: context,
                  type: AppToastType.error,
                  description: message,
                ),
                passwordResetSuccess: () {
                  AppToast.show(
                    context: context,
                    type: AppToastType.success,
                    description: AppStrings.passwordResetSuccessMessage,
                  );
                  // Navigate back to login
                  context.goNamed(AppRoutes.login);
                },
                orElse: () {},
              );
            },
            child: _ResetPasswordView(),
          ),
        ),
      ),
    );
  }
}
