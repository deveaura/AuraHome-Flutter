part of '../../pages/two_factor_auth_page.dart';

class _AuthenticatorCodeEntryView extends StatefulWidget {
  final String secretKey;

  const _AuthenticatorCodeEntryView({required this.secretKey});

  @override
  State<_AuthenticatorCodeEntryView> createState() =>
      _AuthenticatorCodeEntryViewState();
}

class _AuthenticatorCodeEntryViewState
    extends State<_AuthenticatorCodeEntryView> {
  final _codeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(context),
        24.verticalSpace,
        _buildCodeCard(context),
        24.verticalSpace,
        _buildInfoBox(context),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.verifySetup,
          style: AppStyles.f18w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        8.verticalSpace,
        Text(
          AppStrings.enterThe6DigitCode,
          style: AppStyles.f12w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }

  Widget _buildCodeCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          width: 1.r,
        ),
      ),
      child: Column(
        children: [
          _buildPhoneIcon(context),
          24.verticalSpace,
          _buildCodeInputSection(context),
        ],
      ),
    );
  }

  Widget _buildPhoneIcon(BuildContext context) {
    return Container(
      width: 80.r,
      height: 80.r,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Icon(
          LucideIcons.smartphone,
          size: 40.sp,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }

  Widget _buildCodeInputSection(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.verificationCode,
            style: AppStyles.f14w500.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          8.verticalSpace,
          _buildCodeInput(context),
          8.verticalSpace,
          Center(
            child: Text(
              AppStrings.enterCodeFromGoogleAuthenticator,
              style: AppStyles.f14w400.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          16.verticalSpace,
          _buildVerifyButton(context),
        ],
      ),
    );
  }

  Widget _buildCodeInput(BuildContext context) {
    return TextFormField(
      controller: _codeController,
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
      maxLength: 6,
      style: TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.w400,
        color: Theme.of(context).colorScheme.onSurface,
        letterSpacing: 2.4,
      ),
      decoration: InputDecoration(
        hintText: '000000',
        hintStyle: TextStyle(
          fontSize: 24.sp,
          fontWeight: FontWeight.w400,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
          letterSpacing: 2.4,
        ),
        counterText: '',
        filled: true,
        fillColor: Theme.of(
          context,
        ).colorScheme.onSurface.withValues(alpha: 0.03),
        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7.r),
          borderSide: BorderSide(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            width: 1.r,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7.r),
          borderSide: BorderSide(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            width: 1.r,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7.r),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 1.r,
          ),
        ),
      ),
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      validator: (value) {
        if (value == null || value.length != 6) {
          return AppStrings.youMustEnter6Digits;
        }
        return null;
      },
      onChanged: (_) => setState(() {}),
    );
  }

  Widget _buildVerifyButton(BuildContext context) {
    final isCodeComplete = _codeController.text.length == 6;

    return BlocBuilder<TwoFactorAuthCubit, TwoFactorAuthState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          verifyingAuthenticatorCode: (_, __) => true,
          orElse: () => false,
        );

        return SizedBox(
          width: double.infinity,
          height: 48.h,
          child: ElevatedButton(
            onPressed: (!isCodeComplete || isLoading)
                ? null
                : () {
                    if (_formKey.currentState?.validate() ?? false) {
                      context
                          .read<TwoFactorAuthCubit>()
                          .verifyAuthenticatorCode(_codeController.text);
                    }
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.onSurface,
              foregroundColor: Theme.of(context).colorScheme.surface,
              disabledBackgroundColor: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.5),
              disabledForegroundColor: Theme.of(context).colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7.r),
              ),
              elevation: 0,
            ),
            child: isLoading
                ? SizedBox(
                    width: 20.r,
                    height: 20.r,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.r,
                      color: Theme.of(context).colorScheme.surface,
                    ),
                  )
                : Text(
                    AppStrings.verifyAndEnable,
                    style: AppStyles.f14w500.copyWith(
                      color: Theme.of(context).colorScheme.surface,
                    ),
                  ),
          ),
        );
      },
    );
  }

  Widget _buildInfoBox(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            LucideIcons.info,
            size: 20.sp,
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
          12.horizontalSpace,
          Expanded(
            child: Text(
              AppStrings.cantSeeACode,
              style: AppStyles.f12w400.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
