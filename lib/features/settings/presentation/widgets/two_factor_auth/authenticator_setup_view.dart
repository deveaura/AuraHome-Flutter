part of '../../pages/two_factor_auth_page.dart';

class _AuthenticatorSetupView extends StatelessWidget {
  final String secretKey;
  final String qrCodeData;

  const _AuthenticatorSetupView({
    required this.secretKey,
    required this.qrCodeData,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        30.verticalSpace,
        _buildHeader(context),
        24.verticalSpace,
        _buildQRCodeCard(context),
        24.verticalSpace,
        _buildSetupInstructionsCard(context),
        24.verticalSpace,
        _buildConfirmButton(context),
        30.verticalSpace,
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.scanQRCode,
          style: AppStyles.f18w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        8.verticalSpace,
        Text(
          AppStrings.scanQRCodeDescription,
          style: AppStyles.f12w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }

  Widget _buildQRCodeCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.r),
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
          _buildQRCode(context),
          24.verticalSpace,
          Divider(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            height: 1.h,
          ),
          24.verticalSpace,
          _buildManualEntrySection(context),
        ],
      ),
    );
  }

  Widget _buildQRCode(BuildContext context) {
    // If qrCodeData is empty, show a placeholder
    if (qrCodeData.isEmpty) {
      return Container(
        width: 192.r,
        height: 192.r,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            width: 1.5.r,
          ),
        ),
        child: Center(
          child: Icon(
            LucideIcons.qrCode,
            size: 140.sp,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      );
    }

    return Container(
      width: 192.r,
      height: 192.r,
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          width: 1.5.r,
        ),
      ),
      child: QrImageView(
        data: qrCodeData,
        version: QrVersions.auto,
        size: 168.r,
        backgroundColor: Colors.white,
        eyeStyle: const QrEyeStyle(
          eyeShape: QrEyeShape.square,
          color: Colors.black,
        ),
        dataModuleStyle: const QrDataModuleStyle(
          dataModuleShape: QrDataModuleShape.square,
          color: Colors.black,
        ),
        errorCorrectionLevel: QrErrorCorrectLevel.M,
      ),
    );
  }

  Widget _buildManualEntrySection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              AppStrings.cantScan,
              style: AppStyles.f16w600.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            8.horizontalSpace,
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6.r),
                border: Border.all(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.1),
                  width: 1.r,
                ),
              ),
              child: Text(
                AppStrings.manualEntry,
                style: AppStyles.f12w500.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
        12.verticalSpace,
        Text(
          AppStrings.manualEntryDescription,
          style: AppStyles.f12w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
        12.verticalSpace,
        _buildSecretKeyRow(context),
      ],
    );
  }

  Widget _buildSecretKeyRow(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 48.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                secretKey,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ),
        ),
        8.horizontalSpace,
        _CopyButton(textToCopy: secretKey),
      ],
    );
  }

  Widget _buildSetupInstructionsCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          width: 1.r,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.setupInstructions,
            style: AppStyles.f16w600.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          36.verticalSpace,
          _HowItWorksStep(number: '1', text: AppStrings.authenticatorStep1),
          12.verticalSpace,
          _HowItWorksStep(number: '2', text: AppStrings.authenticatorStep2),
          12.verticalSpace,
          _HowItWorksStep(number: '3', text: AppStrings.authenticatorStep3),
        ],
      ),
    );
  }

  Widget _buildConfirmButton(BuildContext context) {
    return BlocBuilder<TwoFactorAuthCubit, TwoFactorAuthState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          confirmingAuthenticator: (_) => true,
          orElse: () => false,
        );
        return SizedBox(
          width: double.infinity,
          height: 48.h,
          child: ElevatedButton(
            onPressed: isLoading
                ? null
                : () => context
                      .read<TwoFactorAuthCubit>()
                      .confirmAuthenticatorScanned(),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.onSurface,
              foregroundColor: Theme.of(context).colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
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
                    AppStrings.iveScannedTheCode,
                    style: AppStyles.f14w500.copyWith(
                      color: Theme.of(context).colorScheme.surface,
                    ),
                  ),
          ),
        );
      },
    );
  }
}

class _CopyButton extends StatefulWidget {
  final String textToCopy;

  const _CopyButton({required this.textToCopy});

  @override
  State<_CopyButton> createState() => _CopyButtonState();
}

class _CopyButtonState extends State<_CopyButton> {
  bool _copied = false;

  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: widget.textToCopy));
    setState(() => _copied = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _copyToClipboard,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        width: 48.r,
        height: 48.r,
        decoration: BoxDecoration(
          color: Theme.of(
            context,
          ).colorScheme.onSurface.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            width: 1.r,
          ),
        ),
        child: Center(
          child: Icon(
            _copied ? LucideIcons.check : LucideIcons.copy,
            size: 16.sp,
            color: _copied
                ? const Color(0xFF00C950)
                : Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
