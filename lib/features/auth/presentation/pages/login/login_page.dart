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
import '../../../../../core/utils/url_utils.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/constants/app_preferences.dart';
import '../../../../../core/constants/app_routes.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/theme/app_styles.dart';
import '../../../../../core/dependencies/injection_container.dart';
import '../../../../../shared/presentation/cubit/session/session_cubit.dart';
import '../../../../../shared/presentation/cubit/theme/theme_cubit.dart';
import '../../../../../shared/presentation/widgets/app_toast.dart';
import '../../../domain/entities/login_result/login_result.dart';
import '../../cubit/auth/auth_cubit.dart';
import '../../widgets/auth_elevated_button.dart';
import '../../widgets/auth_text_form_field.dart';

part '../../widgets/login/login_form.dart';
part 'login_view.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Store the password temporarily for the change password flow
  String? _lastUsedPassword;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => AuthCubit(
          loginUser: getIt(),
          sendEmailOtp: getIt(),
          verifyOtp: getIt(),
          verifyEmail: getIt(),
        ),
        child: SafeArea(
          child: BlocListener<AuthCubit, AuthState>(
            listener: (context, state) {
              state.maybeWhen(
                authError: (message) {
                  AppToast.show(
                    context: context,
                    type: AppToastType.error,
                    description: message,
                  );
                },
                otpRequired: (type, id, email) async {
                  if (type case OtpVerificationType.emailVerification) {
                    await context.read<AuthCubit>().sendEmailOtp(
                      type: type,
                      email: email,
                    );
                    return;
                  }
                  // Navigate to OTP page, pass password for potential change password flow
                  context.pushNamed(
                    AppRoutes.otpVerification,
                    extra: {
                      'type': type,
                      'user_id': id,
                      'email': email,
                      'password': _lastUsedPassword,
                    },
                  );
                },
                otpEmailSent: (type, userId, email, coolDownSeconds) {
                  // Navigate to OTP page, pass password for potential change password flow
                  context.pushNamed(
                    AppRoutes.otpVerification,
                    extra: {
                      'type': type,
                      'user_id': userId,
                      'email': email,
                      'password': _lastUsedPassword,
                    },
                  );
                },
                authenticated: (user, tokens) async {
                  // Check if user requires password change
                  if (user.requiresPasswordChange &&
                      _lastUsedPassword != null) {
                    context.pushNamed(
                      AppRoutes.changePassword,
                      extra: {'old_password': _lastUsedPassword},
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
            child: _LoginView(
              onPasswordUsed: (password) => _lastUsedPassword = password,
            ),
          ),
        ),
      ),
    );
  }
}
