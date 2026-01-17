import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/utils/url_utils.dart';

import '../../../../core/constants/app_locals.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../features/auth/domain/values/logout_type.dart';
import '../../../../shared/presentation/cubit/session/session_cubit.dart';
import '../../../../shared/presentation/cubit/theme/theme_cubit.dart';
import '../../../../shared/presentation/widgets/app_toast.dart';
import '../../../../shared/presentation/widgets/loading_dialog.dart';
import '../../../../shared/presentation/widgets/profile_avatar.dart';
import '../../../auth/domain/entities/user/user.dart';
import '../../../hub/presentation/cubit/hub_cubit.dart';

part '../widgets/account_section.dart';
part '../widgets/ai_support_card.dart';
part '../widgets/appearance_section.dart';
part '../widgets/logout_dialog.dart';
part '../widgets/privacy_section.dart';
part '../widgets/section_card.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.settings,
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
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            spacing: 24.h,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 24.h),
                child: BlocBuilder<SessionCubit, SessionState>(
                  builder: (context, state) {
                    final user = state.maybeWhen(
                      authenticated: (user, _) => user,
                      orElse: () => null,
                    );

                    if (user == null) {
                      return SizedBox.shrink();
                    }

                    return Column(
                      spacing: 12.h,
                      children: [
                        _AccountSection(user: user),
                        _buildSignOutButton(context),
                      ],
                    );
                  },
                ),
              ),
              _AppearanceSection(),
              _PrivacySection(),
              _AISupportCard(),
              24.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }

  TextButton _buildSignOutButton(BuildContext context) {
    return TextButton(
      onPressed: () => _LogoutDialog.show(context),
      style: TextButton.styleFrom(
        backgroundColor: Theme.of(
          context,
        ).colorScheme.onSurface.withValues(alpha: 0.05),
        elevation: 0,
        padding: EdgeInsets.all(12.r),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
          side: BorderSide(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.05),
            width: 1.r,
          ),
        ),
      ),
      child: Row(
        spacing: 8.w,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(LucideIcons.logOut, size: 20.r, color: Colors.red),
          Text(
            AppStrings.signOut,
            style: AppStyles.f14w500.copyWith(color: Colors.red),
          ),
        ],
      ),
    );
  }
}
