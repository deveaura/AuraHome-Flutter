part of '../../pages/otp/otp_verification_page.dart';

class _ResendOtpEmailButton extends StatelessWidget {
  final OtpVerificationType _verificationType;
  final String _email;
  final int _coolDownSeconds;

  const _ResendOtpEmailButton({
    required OtpVerificationType verificationType,
    required String email,
    required int coolDownSeconds,
  }) : _verificationType = verificationType,
       _email = email,
       _coolDownSeconds = coolDownSeconds;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final isDisabled = _coolDownSeconds > 0;
        final isLoading = state.maybeMap(
          sendingOtpEmail: (_) => true,
          orElse: () => false,
        );

        return TextButton(
          onPressed: (isLoading || isDisabled)
              ? null
              : () {
                  context.read<AuthCubit>().sendEmailOtp(
                    type: _verificationType,
                    email: _email,
                  );
                },
          style: TextButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            disabledForegroundColor: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.3),
          ),
          child: Text(
            AppStrings.resend,
            style: AppStyles.f14w500.copyWith(
              color: isDisabled
                  ? Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.3)
                  : Theme.of(context).colorScheme.onSurface,
            ),
          ),
        );
      },
    );
  }
}
