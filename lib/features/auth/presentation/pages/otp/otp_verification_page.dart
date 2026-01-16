import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:pinput/pinput.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/constants/app_preferences.dart';
import '../../../../../core/constants/app_routes.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/dependencies/injection_container.dart';
import '../../../../../core/theme/app_styles.dart';
import '../../../../../core/utilities/globals.dart';
import '../../../../../shared/presentation/cubit/session/session_cubit.dart';
import '../../../../../shared/presentation/widgets/app_toast.dart';
import '../../../domain/entities/login_result/login_result.dart';
import '../../cubit/auth/auth_cubit.dart';
import '../../widgets/auth_elevated_button.dart';

part '../../widgets/otp/cool_down_timer.dart';
part '../../widgets/otp/otp_widget.dart';
part '../../widgets/otp/resend_otp_email_button.dart';
part 'otp_verification_view.dart';

class OtpVerificationPage extends StatelessWidget {
  final int _userId;
  final String _email;
  final OtpVerificationType _verificationType;
  final String? _password;

  const OtpVerificationPage({
    super.key,
    required int userId,
    required String email,
    required OtpVerificationType verificationType,
    String? password,
  }) : _userId = userId,
       _email = email,
       _verificationType = verificationType,
       _password = password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () {
            context.goNamed(AppRoutes.login);
          },
        ),
      ),
      body: SafeArea(
        child: BlocProvider(
          create: (context) => AuthCubit(
            loginUser: getIt(),
            sendEmailOtp: getIt(),
            verifyOtp: getIt(),
            verifyEmail: getIt(),
          ),
          child: BlocListener<AuthCubit, AuthState>(
            listener: (context, state) {
              state.maybeWhen(
                authError: (message) => AppToast.show(
                  context: context,
                  type: AppToastType.error,
                  description: message,
                ),
                otpEmailSent: (_, _, _, coolDownSeconds) => AppToast.show(
                  context: context,
                  type: AppToastType.success,
                  description: AppStrings.otpEmailSentSuccessfully,
                ),
                emailVerified: (user, tokens) async {
                  // If tokens are provided, user is auto-logged in
                  if (tokens != null) {
                    await getIt<SharedPreferencesWithCache>().setBool(
                      AppPreferences.shouldRedirectToHome,
                      !user.requiresPasswordChange,
                    );
                    if (!context.mounted) return;

                    // Check if user requires password change
                    if (user.requiresPasswordChange && _password != null) {
                      context.pushNamed(
                        AppRoutes.changePassword,
                        extra: {'old_password': _password},
                      );
                      return;
                    }
                    context.read<SessionCubit>().setupSession();
                    context.goNamed(AppRoutes.home);
                    return;
                  }

                  // No tokens - user needs to login again
                  AppToast.show(
                    context: context,
                    type: AppToastType.success,
                    description:
                        AppStrings.emailVerifiedSuccessfullyPleaseLogin,
                  );
                  context.goNamed(AppRoutes.login);
                },
                authenticated: (user, tokens) async {
                  await getIt<SharedPreferencesWithCache>().setBool(
                    AppPreferences.shouldRedirectToHome,
                    true,
                  );

                  if (!context.mounted) return;

                  // Check if user requires password change
                  if (user.requiresPasswordChange && _password != null) {
                    context.pushNamed(
                      AppRoutes.changePassword,
                      extra: {'old_password': _password},
                    );
                    return;
                  }

                  // Only set redirect flag if user doesn't require password change
                  // If they need to change password, they should stay in login flow
                  await getIt<SharedPreferencesWithCache>().setBool(
                    AppPreferences.shouldRedirectToHome,
                    true,
                  );

                  if (!context.mounted) return;

                  context.read<SessionCubit>().setupSession();
                  context.goNamed(AppRoutes.home);
                },
                orElse: () {},
              );
            },
            child: _OtpVerificationView(
              userId: _userId,
              email: _email,
              verificationType: _verificationType,
            ),
          ),
        ),
      ),
    );
  }
}
