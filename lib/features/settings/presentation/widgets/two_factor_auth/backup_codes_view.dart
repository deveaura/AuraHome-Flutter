part of '../../pages/two_factor_auth_page.dart';

class _BackupCodesView extends StatefulWidget {
  final List<String> recoveryCodes;

  const _BackupCodesView({required this.recoveryCodes});

  @override
  State<_BackupCodesView> createState() => _BackupCodesViewState();
}

class _BackupCodesViewState extends State<_BackupCodesView> {
  bool _hasConfirmed = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        20.verticalSpace,
        _buildSuccessHeader(context),
        24.verticalSpace,
        _buildDescription(context),
        20.verticalSpace,
        _buildWarningBox(context),
        20.verticalSpace,
        _buildActionButtons(context),
        20.verticalSpace,
        _buildBackupCodesCard(context),
        20.verticalSpace,
        _buildHowToUseCard(context),
        20.verticalSpace,
        _buildConfirmationCheckbox(context),
        20.verticalSpace,
        _buildContinueButton(context),
        20.verticalSpace,
      ],
    );
  }

  Widget _buildSuccessHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40.r,
          height: 40.r,
          decoration: BoxDecoration(
            color: const Color(0xFF00C950).withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            LucideIcons.shieldCheck,
            size: 24.sp,
            color: const Color(0xFF00C950),
          ),
        ),
        12.horizontalSpace,
        Text(
          AppStrings.twoFAEnabled,
          style: AppStyles.f20w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildDescription(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.saveYourBackupCodes,
          style: AppStyles.f18w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        8.verticalSpace,
        Text(
          AppStrings.backupCodesDescription,
          style: AppStyles.f12w400.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }

  Widget _buildWarningBox(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFFFF6900).withValues(alpha: 0.1),
        border: Border.all(
          color: const Color(0xFFFF6900).withValues(alpha: 0.2),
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
            color: const Color(0xFFF54900),
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.important,
                  style: AppStyles.f16w600.copyWith(
                    color: const Color(0xFFF54900),
                  ),
                ),
                4.verticalSpace,
                Text(
                  AppStrings.eachCodeCanOnlyBeUsedOnce,
                  style: AppStyles.f12w400.copyWith(
                    color: const Color(0xFFF54900).withValues(alpha: 0.9),
                  ),
                ),
                4.verticalSpace,
                Text(
                  AppStrings.theseCodesWontBeShownAgain,
                  style: AppStyles.f12w400.copyWith(
                    color: const Color(0xFFF54900).withValues(alpha: 0.9),
                  ),
                ),
                4.verticalSpace,
                Text(
                  AppStrings.keepThemAsSecureAsPassword,
                  style: AppStyles.f12w400.copyWith(
                    color: const Color(0xFFF54900).withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ActionButton(
            icon: LucideIcons.copy,
            label: AppStrings.copyAll,
            onTap: _copyAllCodes,
          ),
        ),
        12.horizontalSpace,
        Expanded(
          child: _ActionButton(
            icon: LucideIcons.download,
            label: AppStrings.download,
            onTap: _downloadPDF,
          ),
        ),
      ],
    );
  }

  Widget _buildBackupCodesCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          width: 0.8.r,
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: List.generate((widget.recoveryCodes.length / 2).ceil(), (
          rowIndex,
        ) {
          final leftIndex = rowIndex * 2;
          final rightIndex = leftIndex + 1;
          return Padding(
            padding: EdgeInsets.only(bottom: rowIndex < 4 ? 6.h : 0),
            child: Row(
              children: [
                Expanded(
                  child: _CodeItem(
                    number: leftIndex + 1,
                    code: widget.recoveryCodes[leftIndex],
                  ),
                ),
                8.horizontalSpace,
                Expanded(
                  child: rightIndex < widget.recoveryCodes.length
                      ? _CodeItem(
                          number: rightIndex + 1,
                          code: widget.recoveryCodes[rightIndex],
                        )
                      : const SizedBox(),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildHowToUseCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05),
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.2),
          width: 0.8.r,
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.howToUseBackupCodes,
            style: AppStyles.f16w600.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          15.verticalSpace,
          _HowToStep(number: 1, text: AppStrings.backupCodesStep1),
          12.verticalSpace,
          _HowToStep(number: 2, text: AppStrings.backupCodesStep2),
          12.verticalSpace,
          _HowToStep(number: 3, text: AppStrings.backupCodesStep3),
        ],
      ),
    );
  }

  Widget _buildConfirmationCheckbox(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          width: 0.8.r,
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => setState(() => _hasConfirmed = !_hasConfirmed),
            child: Container(
              width: 16.r,
              height: 16.r,
              margin: EdgeInsets.only(top: 0.h),
              decoration: BoxDecoration(
                color: _hasConfirmed
                    ? Theme.of(context).colorScheme.primary
                    : const Color(0xFFE5E5E5).withValues(alpha: 0.3),
                border: Border.all(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.1),
                  width: 0.8.r,
                ),
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: _hasConfirmed
                  ? Icon(LucideIcons.check, size: 12.sp, color: Colors.white)
                  : null,
            ),
          ),
          12.horizontalSpace,
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _hasConfirmed = !_hasConfirmed),
              child: Text(
                AppStrings.backupCodesConfirmation,
                style: AppStyles.f12w400.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContinueButton(BuildContext context) {
    final isEnabled = _hasConfirmed;
    return GestureDetector(
      onTap: isEnabled
          ? () => context.read<TwoFactorAuthCubit>().continueFromBackupCodes()
          : null,
      child: Container(
        width: double.infinity,
        height: 48.h,
        decoration: BoxDecoration(
          color: isEnabled
              ? Theme.of(context).colorScheme.onSurface
              : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(6.8.r),
        ),
        child: Center(
          child: Text(
            AppStrings.continueToSettings,
            style: AppStyles.f14w500.copyWith(
              color: Theme.of(context).colorScheme.surface,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _copyAllCodes() async {
    final formattedCodes = widget.recoveryCodes
        .asMap()
        .entries
        .map((e) => '${e.key + 1}. ${e.value}')
        .join('\n');

    await Clipboard.setData(ClipboardData(text: formattedCodes));

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppStrings.backupCodesCopied),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _downloadPDF() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        theme: pw.ThemeData.withFont(
          base: await PdfGoogleFonts.robotoRegular(),
          bold: await PdfGoogleFonts.robotoBold(),
        ),
        build: (pw.Context pdfContext) {
          return pw.Container(
            padding: const pw.EdgeInsets.all(40),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  AppStrings.backupCodesPdfTitle,
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 10),
                pw.Text(
                  AppStrings.backupCodesPdfSubtitle,
                  style: pw.TextStyle(fontSize: 16, color: PdfColors.grey700),
                ),
                pw.SizedBox(height: 30),
                pw.Container(
                  padding: const pw.EdgeInsets.all(20),
                  decoration: pw.BoxDecoration(
                    color: PdfColors.red50,
                    border: pw.Border.all(color: PdfColors.red200),
                    borderRadius: const pw.BorderRadius.all(
                      pw.Radius.circular(8),
                    ),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        AppStrings.important,
                        style: pw.TextStyle(
                          fontSize: 14,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.red900,
                        ),
                      ),
                      pw.SizedBox(height: 8),
                      pw.Text(
                        AppStrings.eachCodeCanOnlyBeUsedOnce.replaceFirst(
                          '•',
                          '-',
                        ),
                        style: pw.TextStyle(
                          fontSize: 12,
                          color: PdfColors.red900,
                        ),
                      ),
                      pw.Text(
                        AppStrings.theseCodesWontBeShownAgain.replaceFirst(
                          '•',
                          '-',
                        ),
                        style: pw.TextStyle(
                          fontSize: 12,
                          color: PdfColors.red900,
                        ),
                      ),
                      pw.Text(
                        AppStrings.keepThemAsSecureAsPassword.replaceFirst(
                          '•',
                          '-',
                        ),
                        style: pw.TextStyle(
                          fontSize: 12,
                          color: PdfColors.red900,
                        ),
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: 30),
                pw.Text(
                  AppStrings.backupCodesYourBackupCodes,
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 15),
                pw.Container(
                  padding: const pw.EdgeInsets.all(20),
                  decoration: pw.BoxDecoration(
                    color: PdfColors.grey100,
                    borderRadius: const pw.BorderRadius.all(
                      pw.Radius.circular(8),
                    ),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      for (int i = 0; i < widget.recoveryCodes.length; i += 2)
                        pw.Padding(
                          padding: const pw.EdgeInsets.only(bottom: 12),
                          child: pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Expanded(
                                child: pw.Row(
                                  children: [
                                    pw.Container(
                                      width: 30,
                                      height: 30,
                                      decoration: pw.BoxDecoration(
                                        border: pw.Border.all(
                                          color: PdfColors.grey400,
                                        ),
                                        borderRadius: const pw.BorderRadius.all(
                                          pw.Radius.circular(4),
                                        ),
                                      ),
                                      child: pw.Center(
                                        child: pw.Text(
                                          '${i + 1}',
                                          style: pw.TextStyle(
                                            fontSize: 12,
                                            fontWeight: pw.FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                    pw.SizedBox(width: 12),
                                    pw.Text(
                                      widget.recoveryCodes[i],
                                      style: pw.TextStyle(
                                        fontSize: 14,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (i + 1 < widget.recoveryCodes.length)
                                pw.Expanded(
                                  child: pw.Row(
                                    children: [
                                      pw.Container(
                                        width: 30,
                                        height: 30,
                                        decoration: pw.BoxDecoration(
                                          border: pw.Border.all(
                                            color: PdfColors.grey400,
                                          ),
                                          borderRadius:
                                              const pw.BorderRadius.all(
                                                pw.Radius.circular(4),
                                              ),
                                        ),
                                        child: pw.Center(
                                          child: pw.Text(
                                            '${i + 2}',
                                            style: pw.TextStyle(
                                              fontSize: 12,
                                              fontWeight: pw.FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                      pw.SizedBox(width: 12),
                                      pw.Text(
                                        widget.recoveryCodes[i + 1],
                                        style: pw.TextStyle(
                                          fontSize: 14,
                                          fontWeight: pw.FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              else
                                pw.Expanded(child: pw.SizedBox()),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                pw.SizedBox(height: 30),
                pw.Text(
                  AppStrings.backupCodesHowToUseTitle,
                  style: pw.TextStyle(
                    fontSize: 14,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 10),
                pw.Text(
                  '1. ${AppStrings.backupCodesStep1}',
                  style: pw.TextStyle(fontSize: 12),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  '2. ${AppStrings.backupCodesStep2}',
                  style: pw.TextStyle(fontSize: 12),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  '3. ${AppStrings.backupCodesStep3}',
                  style: pw.TextStyle(fontSize: 12),
                ),
              ],
            ),
          );
        },
      ),
    );

    await Printing.sharePdf(
      bytes: await pdf.save(),
      filename: 'aurahome_backup_codes.pdf',
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppStrings.backupCodesDownloaded),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36.h,
        decoration: BoxDecoration(
          color: const Color(0xFFE5E5E5).withValues(alpha: 0.3),
          border: Border.all(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            width: 0.8.r,
          ),
          borderRadius: BorderRadius.circular(6.8.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16.sp,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            8.horizontalSpace,
            Text(
              label,
              style: AppStyles.f14w500.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CodeItem extends StatelessWidget {
  final int number;
  final String code;

  const _CodeItem({required this.number, required this.code});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          width: 1.r,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 32.r,
            height: 32.r,
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.1),
                width: 1.r,
              ),
              borderRadius: BorderRadius.circular(6.8.r),
            ),
            child: Center(
              child: Text(
                number.toString(),
                style: AppStyles.f12w500.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ),
          12.horizontalSpace,
          Text(
            code,
            style: TextStyle(
              fontFamily: 'Courier',
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.33,
            ),
          ),
        ],
      ),
    );
  }
}

class _HowToStep extends StatelessWidget {
  final int number;
  final String text;

  const _HowToStep({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24.r,
          height: 24.r,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              number.toString(),
              style: AppStyles.f14w400.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ),
        12.horizontalSpace,
        Expanded(
          child: Text(
            text,
            style: AppStyles.f12w400.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
        ),
      ],
    );
  }
}
