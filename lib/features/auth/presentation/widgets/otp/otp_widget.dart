part of '../../pages/otp/otp_verification_page.dart';

class _OtpWidget extends StatelessWidget {
  final TextEditingController textController;

  const _OtpWidget({required this.textController});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Pinput(
        controller: textController,
        validator: FormBuilderValidators.compose([
          FormBuilderValidators.required(errorText: AppStrings.errorEmpty),
          FormBuilderValidators.minLength(
            6,
            errorText: AppStrings.invalidLoginCredentials,
          ),
        ]),
        onCompleted: (value) {
          // Handle OTP completion
        },
        length: 6,
        defaultPinTheme: PinTheme(
          width: 40.w,
          height: 40.h,
          textStyle: AppStyles.f15w700.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.8),
          ),
          decoration: BoxDecoration(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.1),
            ),
          ),
        ),
      ),
    );
  }
}
