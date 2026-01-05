import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/constants/app_preferences.dart';
import '../../../../../core/constants/app_routes.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/dependencies/injection_container.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_styles.dart';
import '../../../../../shared/presentation/cubit/session/session_cubit.dart';
import '../../../../../shared/presentation/widgets/app_toast.dart';
import '../../cubit/change_password/change_password_cubit.dart';
import '../../widgets/auth_elevated_button.dart';
import '../../widgets/auth_text_form_field.dart';

part 'change_password_view.dart';

/// Page for forced password change when `requiresPasswordChange` is true
class ChangePasswordPage extends StatelessWidget {
  final String oldPassword;

  const ChangePasswordPage({super.key, required this.oldPassword});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocProvider(
          create: (context) => ChangePasswordCubit(changePassword: getIt()),
          child: BlocListener<ChangePasswordCubit, ChangePasswordState>(
            listener: (context, state) {
              state.maybeWhen(
                error: (message) => AppToast.show(
                  context: context,
                  type: AppToastType.error,
                  description: message,
                ),
                success: () async {
                  // Set redirect flag now that password is changed
                  await getIt<SharedPreferencesWithCache>().setBool(
                    AppPreferences.shouldRedirectToHome,
                    true,
                  );

                  if (!context.mounted) return;

                  AppToast.show(
                    context: context,
                    type: AppToastType.success,
                    description: AppStrings.passwordChangedSuccessMessage,
                  );

                  // Navigate to home page
                  context.read<SessionCubit>().setupSession();
                  context.goNamed(AppRoutes.home);
                },
                orElse: () {},
              );
            },
            child: _ChangePasswordView(oldPassword: oldPassword),
          ),
        ),
      ),
    );
  }
}
