import 'package:aurahome/shared/presentation/cubit/session/session_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_styles.dart';
import '../../domain/entities/device_limit/device_limit.dart';
import '../../domain/entities/subscription/subscription.dart';
import '../../domain/entities/subscription_plan/subscription_plan.dart';
import '../cubit/subscription_cubit.dart';
import '../widgets/billing_history_card.dart';
import '../widgets/current_plan_card.dart';
import '../widgets/manage_subscription_card.dart';
import '../widgets/plan_card.dart';
import '../widgets/support_card.dart';
import '../widgets/usage_card.dart';

part '../mocks/mock_subscription.dart';
part '../widgets/billing_history_modal.dart';
part '../widgets/no_subscription_card.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SubscriptionCubit, SubscriptionState>(
      listener: (context, state) {
        state.whenOrNull(
          loaded: (_, _, currentSubscription, _) {
            // Update the runtime state of subscription in SessionCubit
            context.read<SessionCubit>().updateSubscriptionStatus(
              currentSubscription != null,
            );
          },
        );
      },
      builder: (context, state) {
        return state.when(
          initial: () => const SizedBox.shrink(),
          loading: () => _buildContent(context, isLoading: true),
          error: (message) => Center(
            child: Text(
              message,
              style: AppStyles.f16w500.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          loaded: (plans, history, currentSubscription, deviceLimit) =>
              _buildContent(
                context,
                isLoading: false,
                currentSubscription: currentSubscription,
                plans: plans,
                history: history,
                deviceLimit: deviceLimit,
              ),
        );
      },
    );
  }

  Widget _buildContent(
    BuildContext context, {
    required bool isLoading,
    Subscription? currentSubscription,
    List<SubscriptionPlan>? plans,
    List<Subscription>? history,
    DeviceLimit? deviceLimit,
  }) {
    final displayPlans = plans ?? _mockPlans;
    final displayHistory = history ?? _mockHistory;
    final displayDeviceLimit = deviceLimit ?? _mockDeviceLimit;

    return Skeletonizer(
      enabled: isLoading,
      child: RefreshIndicator(
        displacement: 50.h,
        onRefresh: () async {
          context.read<SubscriptionCubit>().loadSubscriptionData(
            hasActiveSubscription: currentSubscription != null,
          );
        },
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),
              if (currentSubscription == null)
                const _NoSubscriptionCard()
              else ...[
                _buildSectionTitle(
                  context,
                  title: AppStrings.subscriptionCurrentPlan,
                ),
                SizedBox(height: 16.h),
                CurrentPlanCard(
                  subscription: currentSubscription,
                  priceFormatted: displayPlans
                      .where((p) => p.name == currentSubscription.planName)
                      .firstOrNull
                      ?.priceFormatted,
                ),
                SizedBox(height: 24.h),
                _buildSectionTitle(
                  context,
                  title: AppStrings.subscriptionUsageThisMonth,
                ),
                SizedBox(height: 16.h),
                UsageCard(
                  subscription: currentSubscription,
                  deviceLimit: displayDeviceLimit,
                ),
                SizedBox(height: 24.h),
                _buildSectionTitle(
                  context,
                  title: AppStrings.manageSubscription,
                ),
                SizedBox(height: 16.h),
                ManageSubscriptionCard(subscription: currentSubscription),
              ],
              SizedBox(height: 24.h),
              _buildSectionTitle(
                context,
                title: AppStrings.subscriptionAvailablePlans,
              ),
              SizedBox(height: 16.h),
              ...displayPlans.map(
                (plan) => Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: PlanCard(
                    plan: plan,
                    isCurrentPlan: plan.name == currentSubscription?.planName,
                    scrollController: _scrollController,
                  ),
                ),
              ),
              SizedBox(height: 24.h),
              _buildSectionTitle(
                context,
                title: AppStrings.billingHistory,
                onViewAllPressed: () {
                  _BillingHistoryModal.show(context, displayHistory);
                },
              ),
              if (displayHistory.isNotEmpty)
                BillingHistoryCard(subscription: displayHistory.first)
              else
                Text(
                  AppStrings.noBillingHistoryAvailable,
                  style: AppStyles.f14w400.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              SizedBox(height: 24.h),
              const SupportCard(),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(
    BuildContext context, {
    required String title,
    VoidCallback? onViewAllPressed,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppStyles.f18w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        if (onViewAllPressed != null)
          TextButton(
            onPressed: onViewAllPressed,
            child: Text(
              AppStrings.viewAll,
              style: AppStyles.f14w500.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
      ],
    );
  }
}
