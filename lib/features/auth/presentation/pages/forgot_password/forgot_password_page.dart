import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../../core/utils/url_utils.dart';

import '../../../../../core/constants/app_routes.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/dependencies/injection_container.dart';
import '../../../../../core/theme/app_styles.dart';
import '../../../../../shared/presentation/widgets/app_toast.dart';
import '../../cubit/forgot_password/forgot_password_cubit.dart';
import '../../widgets/auth_elevated_button.dart';
import '../../widgets/auth_text_form_field.dart';

part 'forgot_password_view.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocProvider(
          create: (context) => ForgotPasswordCubit(
            forgotPassword: getIt(),
            verifyOtp: getIt(),
            resetPassword: getIt(),
          ),
          child: BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
            listener: (context, state) {
              state.maybeWhen(
                error: (message) => AppToast.show(
                  context: context,
                  type: AppToastType.error,
                  description: message,
                ),
                otpSent: (email, userId) {
                  AppToast.show(
                    context: context,
                    type: AppToastType.success,
                    description: AppStrings.otpEmailSentSuccessfully,
                  );
                  // Navigate to OTP verification page for password reset
                  // Use pushNamed to preserve the ForgotPasswordCubit instance
                  context.pushNamed(
                    AppRoutes.passwordResetOtp,
                    extra: {
                      'email': email,
                      'user_id': userId,
                      'cubit': context.read<ForgotPasswordCubit>(),
                    },
                  );
                },
                orElse: () {},
              );
            },
            child: _ForgotPasswordView(),
          ),
        ),
      ),
    );
  }
}
