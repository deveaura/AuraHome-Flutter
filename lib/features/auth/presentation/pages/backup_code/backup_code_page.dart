import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/constants/app_preferences.dart';
import '../../../../../core/constants/app_routes.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/dependencies/injection_container.dart';
import '../../../../../core/theme/app_styles.dart';
import '../../../../../shared/presentation/cubit/session/session_cubit.dart';
import '../../../../../shared/presentation/widgets/app_toast.dart';
import '../../../domain/entities/login_result/login_result.dart';
import '../../cubit/auth/auth_cubit.dart';
import '../../widgets/auth_elevated_button.dart';

class _BackupCodeFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Remove all non-alphanumeric characters
    final text = newValue.text.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');

    // Limit to 8 characters (without dash)
    final limitedText = text.length > 8 ? text.substring(0, 8) : text;

    // Add dash after 4th character if length > 4
    final formattedText = limitedText.length > 4
        ? '${limitedText.substring(0, 4)}-${limitedText.substring(4)}'
        : limitedText;

    // Calculate cursor position
    int cursorPosition = newValue.selection.baseOffset;
    int dashesBeforeCursor = 0;

    // Count dashes before cursor in formatted text
    if (cursorPosition > 4) {
      dashesBeforeCursor = 1;
    }

    // Adjust cursor position for the dash
    final newCursorPosition = cursorPosition + dashesBeforeCursor;

    return TextEditingValue(
      text: formattedText.toUpperCase(),
      selection: TextSelection.collapsed(
        offset: newCursorPosition.clamp(0, formattedText.length),
      ),
    );
  }
}

class BackupCodePage extends StatefulWidget {
  final int userId;
  final String email;
  final String? password;

  const BackupCodePage({
    super.key,
    required this.userId,
    required this.email,
    this.password,
  });

  @override
  State<BackupCodePage> createState() => _BackupCodePageState();
}

class _BackupCodePageState extends State<BackupCodePage> {
  final _backupCodeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _backupCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: () => context.pop())),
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
                authenticated: (user, tokens) async {
                  await getIt<SharedPreferencesWithCache>().setBool(
                    AppPreferences.shouldRedirectToHome,
                    true,
                  );

                  if (!context.mounted) return;

                  // Check if user requires password change
                  if (user.requiresPasswordChange && widget.password != null) {
                    context.pushNamed(
                      AppRoutes.changePassword,
                      extra: {'old_password': widget.password},
                    );
                  } else {
                    if (!context.mounted) return;

                    context.read<SessionCubit>().setupSession();
                    context.goNamed(AppRoutes.home);
                  }
                },
                orElse: () {},
              );
            },
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),
                  32.verticalSpace,
                  _buildForm(context),
                  32.verticalSpace,
                  _buildWarningBox(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Container(
            width: 64.r,
            height: 64.r,
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              LucideIcons.key,
              size: 32.sp,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
        16.verticalSpace,
        Text(
          AppStrings.useBackupCode,
          style: AppStyles.f32w700.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
            letterSpacing: -0.64,
          ),
          textAlign: TextAlign.center,
        ),
        16.verticalSpace,
        Text(
          AppStrings.enterOneOfYourBackupCodes,
          style: AppStyles.f16w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildForm(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.backupCode,
            style: AppStyles.f16w400.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          8.verticalSpace,
          TextFormField(
            controller: _backupCodeController,
            textCapitalization: TextCapitalization.characters,
            inputFormatters: [_BackupCodeFormatter()],
            style: AppStyles.f14w400.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
            decoration: InputDecoration(
              hintText: AppStrings.backupCodePlaceholder,
              hintStyle: AppStyles.f14w400.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
              filled: true,
              fillColor: const Color(0xFFE5E5E5).withValues(alpha: 0.3),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 14.h,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6.8.r),
                borderSide: BorderSide(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.1),
                  width: 0.8.r,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6.8.r),
                borderSide: BorderSide(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.1),
                  width: 0.8.r,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6.8.r),
                borderSide: BorderSide(
                  color: Theme.of(context).colorScheme.primary,
                  width: 0.8.r,
                ),
              ),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return AppStrings.errorEmpty;
              }
              // Remove hyphen for validation
              final cleanValue = value.replaceAll('-', '');
              if (cleanValue.length != 8) {
                return 'Backup code must be 8 characters';
              }
              return null;
            },
            onChanged: (_) => setState(() {}),
          ),
          8.verticalSpace,
          Text(
            AppStrings.backupCodeFormat,
            style: AppStyles.f14w400.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
          24.verticalSpace,
          _buildVerifyButton(context),
        ],
      ),
    );
  }

  Widget _buildVerifyButton(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          authLoading: () => true,
          orElse: () => false,
        );

        final isEnabled = _backupCodeController.text.trim().isNotEmpty;

        return SizedBox(
          width: double.infinity,
          child: AuthElevatedButton(
            onPressed: () {
              if (!isEnabled || isLoading) return;

              if (_formKey.currentState?.validate() ?? false) {
                final code = _backupCodeController.text.trim().toUpperCase();

                context.read<AuthCubit>().verifyOtp(
                  userId: widget.userId,
                  code: code,
                  verificationType: OtpVerificationType.recoveryCode,
                );
              }
            },
            text: AppStrings.verifyAndContinue,
            isLoading: isLoading,
            textStyle: AppStyles.f14w500.copyWith(
              color: Theme.of(context).colorScheme.surface,
            ),
            buttonColor: isEnabled
                ? Theme.of(context).colorScheme.onSurface
                : Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        );
      },
    );
  }

  Widget _buildWarningBox(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          width: 0.8.r,
        ),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            LucideIcons.triangleAlert,
            size: 20.sp,
            color: Theme.of(context).colorScheme.onSurface,
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.oneTimeUse,
                  style: AppStyles.f16w400.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                4.verticalSpace,
                Text(
                  AppStrings.onceUsedThisBackupCodeWillBeInvalidated,
                  style: AppStyles.f14w400.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
