import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_styles.dart';

class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.faq,
          style: AppStyles.f20w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        leading: BackButton(
          onPressed: () => context.pop(),
          color: Theme.of(context).colorScheme.onSurface,
        ),
        shape: Border(
          bottom: BorderSide(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.1),
            width: 1.r,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: 0.1),
                      Theme.of(
                        context,
                      ).colorScheme.secondary.withValues(alpha: 0.05),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.2),
                    width: 1.r,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(
                        LucideIcons.circleAlert,
                        color: Theme.of(context).colorScheme.onPrimary,
                        size: 24.sp,
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.frequentlyAskedQuestions,
                            style: AppStyles.f18w600.copyWith(
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            AppStrings.faqContent,
                            style: AppStyles.f14w400.copyWith(
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2, end: 0),
              SizedBox(height: 24.h),
              _buildFaqItem(
                context,
                "How do I reset my password?",
                "You can reset your password by going to the login screen and clicking on 'Forgot Password'.",
                LucideIcons.lock,
                0,
              ),
              _buildFaqItem(
                context,
                "How do I add a new device?",
                "Contact your administrator to add new devices to your AuraHome network.",
                LucideIcons.housePlus,
                1,
              ),
              _buildFaqItem(
                context,
                "Is my data secure?",
                "Yes, AuraHome uses end-to-end encryption to ensure your data is safe and private.",
                LucideIcons.shield,
                2,
              ),
              _buildFaqItem(
                context,
                "How do I contact support?",
                "You can contact support through the settings menu or email us at support@aurahome.com.",
                LucideIcons.messageCircle,
                3,
              ),
              _buildFaqItem(
                context,
                "What devices are compatible?",
                "AuraHome is compatible with most IoT devices including smart lights, thermostats, and security cameras.",
                LucideIcons.smartphone,
                4,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFaqItem(
    BuildContext context,
    String question,
    String answer,
    IconData icon,
    int index,
  ) {
    final isDarkMode = Theme.brightnessOf(context) == Brightness.dark;
    return Container(
          clipBehavior: Clip.hardEdge,
          margin: EdgeInsets.only(bottom: 12.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: Theme.of(context).colorScheme.outlineVariant,
              width: 1.r,
            ),
            boxShadow: [
              BoxShadow(
                color: Theme.of(
                  context,
                ).colorScheme.shadow.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Theme(
            data: Theme.of(context).copyWith(
              dividerColor: Colors.transparent,
              splashColor: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.05),
            ),
            child: ExpansionTile(
              tilePadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 4.h,
              ),
              childrenPadding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              backgroundColor: Theme.of(context).colorScheme.surface,
              leading: Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  icon,
                  color: (isDarkMode)
                      ? Theme.of(context).colorScheme.secondary
                      : Theme.of(context).colorScheme.primary,
                  size: 20.sp,
                ),
              ),
              title: Text(
                question,
                style: AppStyles.f16w600.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              iconColor: Theme.of(context).colorScheme.primary,
              collapsedIconColor: Theme.of(
                context,
              ).colorScheme.onSurfaceVariant,
              children: [
                Container(
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest
                            .withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            LucideIcons.lightbulb,
                            size: 16.sp,
                            color: (isDarkMode)
                                ? Theme.of(context).colorScheme.secondary
                                : Theme.of(context).colorScheme.primary,
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: Text(
                              answer,
                              style: AppStyles.f14w400.copyWith(
                                color: Theme.of(context).colorScheme.onSurface,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 300.ms)
                    .slideY(begin: -0.1, end: 0),
              ],
            ),
          ),
        )
        .animate(delay: (index * 100).ms)
        .fadeIn(duration: 400.ms)
        .slideX(begin: -0.1, end: 0);
  }
}
