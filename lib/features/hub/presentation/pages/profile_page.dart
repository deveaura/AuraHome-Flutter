import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../core/utilities/globals.dart';
import '../../../../shared/presentation/cubit/session/session_cubit.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<SessionCubit, SessionState>(
          builder: (context, state) {
            return state.maybeWhen(
              authenticated: (user, _) => SingleChildScrollView(
                padding: EdgeInsets.all(24.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context, user.name, user.email),
                    SizedBox(height: 32.h),
                    _buildSectionTitle(context, AppStrings.accountInfo),
                    SizedBox(height: 16.h),
                    _buildInfoCard(
                      context,
                      children: [
                        _buildInfoRow(
                          context,
                          AppStrings.username,
                          user.username,
                          LucideIcons.user,
                        ),
                        _buildDivider(context),
                        _buildInfoRow(
                          context,
                          AppStrings.email,
                          user.email,
                          LucideIcons.mail,
                        ),
                        _buildDivider(context),
                        _buildInfoRow(
                          context,
                          AppStrings.phone,
                          user.phone,
                          LucideIcons.phone,
                        ),
                        _buildDivider(context),
                        _buildInfoRow(
                          context,
                          AppStrings.address,
                          user.address,
                          LucideIcons.mapPin,
                        ),
                        _buildDivider(context),
                        _buildInfoRow(
                          context,
                          AppStrings.accountCreated,
                          formatDate(user.createdAt),
                          LucideIcons.calendarDays,
                        ),
                      ],
                    ),
                    SizedBox(height: 32.h),
                    _buildSectionTitle(context, AppStrings.security),
                    SizedBox(height: 16.h),
                    _buildInfoCard(
                      context,
                      children: [
                        _buildInfoRow(
                          context,
                          AppStrings.twoFactorAuth,
                          user.twoFactorEnabled
                              ? AppStrings.enabled
                              : AppStrings.disabled,
                          LucideIcons.lock,
                          valueColor: user.twoFactorEnabled
                              ? Colors.green
                              : Colors.red,
                          onTap: () => context.goNamed(AppRoutes.twoFactorAuth),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              orElse: () => const Center(child: CircularProgressIndicator()),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String name, String email) {
    return Row(
      children: [
        CircleAvatar(
          radius: 32.r,
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Text(
            name.isNotEmpty ? name[0].toUpperCase() : '?',
            style: AppStyles.f24w600.copyWith(
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  name,
                  style: AppStyles.f20w700.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  email,
                  style: AppStyles.f14w400.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: AppStyles.f16w700.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Widget _buildInfoCard(
    BuildContext context, {
    required List<Widget> children,
  }) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: BorderSide(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          width: 1.w,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value,
    IconData icon, {
    Color? valueColor,
    VoidCallback? onTap,
  }) {
    final child = Padding(
      padding: EdgeInsets.all(16.r),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20.sp,
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppStyles.f12w400.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  value,
                  style: AppStyles.f14w500.copyWith(
                    color:
                        valueColor ?? Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null)
            Icon(
              LucideIcons.chevronRight,
              size: 20.sp,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.4),
            ),
        ],
      ),
    );

    if (onTap != null) {
      return InkWell(onTap: onTap, child: child);
    }
    return child;
  }

  Widget _buildDivider(BuildContext context) {
    return Divider(
      height: 1.h,
      thickness: 1.h,
      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
    );
  }
}
