import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:pinput/pinput.dart';

import '../../../../../core/constants/app_routes.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/theme/app_styles.dart';
import '../../../../../shared/presentation/widgets/app_toast.dart';
import '../../cubit/forgot_password/forgot_password_cubit.dart';
import '../../widgets/auth_elevated_button.dart';

part 'password_reset_otp_view.dart';

class PasswordResetOtpPage extends StatelessWidget {
  final int _userId;
  final String _email;
  final ForgotPasswordCubit _cubit;

  const PasswordResetOtpPage({
    super.key,
    required int userId,
    required String email,
    required ForgotPasswordCubit cubit,
  }) : _userId = userId,
       _email = email,
       _cubit = cubit;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: () => context.pop())),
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
                otpVerified: (token) {
                  // Navigate to reset password page
                  // Use pushNamed to keep the cubit alive across the flow
                  context.pushNamed(
                    AppRoutes.resetPassword,
                    extra: {'cubit': _cubit},
                  );
                },
                orElse: () {},
              );
            },
            child: _PasswordResetOtpView(userId: _userId, email: _email),
          ),
        ),
      ),
    );
  }
}
