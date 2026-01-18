import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../shared/presentation/cubit/session/session_cubit.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../../../subscription/presentation/pages/subscription_page.dart';
import '../cubit/hub_cubit.dart';
import '../widgets/hub_weather_widget.dart';
import 'profile_page.dart';

class HubPage extends StatefulWidget {
  const HubPage({super.key});

  @override
  State<HubPage> createState() => _HubPageState();
}

class _HubPageState extends State<HubPage> {
  late PageController _pageController;
  bool _isProgrammatic = false;
  int? _programmaticTargetIndex;

  // Prevent calling inherited widgets from initState —
  // didChangeDependencies is the correct place to read `context.locale`.
  bool _didFetchWeather = false;
  String? _lastWeatherLocale;

  @override
  void initState() {
    super.initState();

    // Fetching weather depends on an inherited widget (EasyLocalization).
    // That call is moved to `didChangeDependencies` to avoid calling
    // `dependOnInheritedWidgetOfExactType` during `initState`.

    // Check if user has active subscription
    final hasActiveSubscription = context.read<SessionCubit>().state.maybeWhen(
      authenticated: (_, hasActiveSubscription) => hasActiveSubscription,
      orElse: () => false,
    );

    // If no active subscription, navigate to subscription page (index 2)
    final initial = hasActiveSubscription
        ? context.read<HubCubit>().state.pageIndex
        : 2;

    _pageController = PageController(initialPage: initial);

    // Update HubCubit state if navigating to subscription page
    if (!hasActiveSubscription) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<HubCubit>().setIndex(2);
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Safe to read inherited widgets here (e.g. EasyLocalization).
    final currentLocale = context.locale.toLanguageTag();

    // Run once on first attach, and re-run if locale actually changes.
    if (!_didFetchWeather || _lastWeatherLocale != currentLocale) {
      _didFetchWeather = true;
      _lastWeatherLocale = currentLocale;
      context.read<HubCubit>().fetchWeather(language: currentLocale);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color navbarSelectedIndicatorColor;

    if (Theme.brightnessOf(context) == Brightness.dark) {
      navbarSelectedIndicatorColor = Theme.of(context).colorScheme.secondary;
    } else {
      navbarSelectedIndicatorColor = Theme.of(context).colorScheme.primary;
    }
    return BlocConsumer<HubCubit, HubState>(
      listener: (context, state) {
        // Animate to page when shouldAnimateToPage is true
        if (state.shouldAnimateToPage) {
          _isProgrammatic = true;
          _programmaticTargetIndex = state.pageIndex;
          _pageController.animateToPage(
            state.pageIndex,
            duration: 300.ms,
            curve: Curves.easeInOut,
          );
          // Reset the flag
          context.read<HubCubit>().setIndex(state.pageIndex);
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                _buildAppBar(context),
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (index) {
                      // If programmatic navigation is in progress, ignore intermediate
                      // page changes until the controller reaches the requested target.
                      if (_isProgrammatic) {
                        if (index == _programmaticTargetIndex) {
                          _isProgrammatic = false;
                          _programmaticTargetIndex = null;
                          if (context.read<HubCubit>().state.pageIndex !=
                              index) {
                            context.read<HubCubit>().setIndex(index);
                          }
                        } else {
                          // Ignore intermediate page-change events
                          return;
                        }
                      } else {
                        context.read<HubCubit>().setIndex(index);
                      }
                    },
                    children: [HomePage(), ProfilePage(), SubscriptionPage()],
                  ),
                ),
              ],
            ),
          ),

          bottomNavigationBar: NavigationBar(
            selectedIndex: state.pageIndex,
            indicatorColor: navbarSelectedIndicatorColor,
            backgroundColor: Theme.of(
              context,
            ).colorScheme.secondary.withValues(alpha: 0.05),
            onDestinationSelected: (index) {
              // Start programmatic navigation and animate directly to target.
              _isProgrammatic = true;
              _programmaticTargetIndex = index;
              context.read<HubCubit>().setIndex(index);
              _pageController.animateToPage(
                index,
                duration: 300.ms,
                curve: Curves.easeInOut,
              );
            },
            destinations: [
              NavigationDestination(
                label: AppStrings.navHome,
                icon: _buildDestinationIcon(
                  context,
                  iconData: LucideIcons.house,
                  isSelected: false,
                ),
                selectedIcon: _buildDestinationIcon(
                  context,
                  iconData: LucideIcons.house,
                  isSelected: true,
                ),
              ),
              NavigationDestination(
                label: AppStrings.navProfile,
                icon: _buildDestinationIcon(
                  context,
                  iconData: LucideIcons.user,
                  isSelected: false,
                ),
                selectedIcon: _buildDestinationIcon(
                  context,
                  iconData: LucideIcons.user,
                  isSelected: true,
                ),
              ),
              NavigationDestination(
                label: AppStrings.navSubscription,
                icon: _buildDestinationIcon(
                  context,
                  iconData: LucideIcons.creditCard,
                  isSelected: false,
                ),
                selectedIcon: _buildDestinationIcon(
                  context,
                  iconData: LucideIcons.creditCard,
                  isSelected: true,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDestinationIcon(
    BuildContext context, {
    required IconData iconData,
    required bool isSelected,
  }) {
    final Color navbarIconColor;
    final Color navbarSelectedIconColor;

    if (Theme.brightnessOf(context) == Brightness.dark) {
      navbarIconColor = Theme.of(context).colorScheme.onSurface;
      navbarSelectedIconColor = Theme.of(context).colorScheme.primary;
    } else {
      navbarIconColor = Theme.of(context).colorScheme.onSurface;
      navbarSelectedIconColor = Theme.of(context).colorScheme.secondary;
    }
    return Icon(
      iconData,
      size: 20.sp,
      color: isSelected ? navbarSelectedIconColor : navbarIconColor,
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        vertical: 16.h,
      ).copyWith(start: 20.w, end: 10.w),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
            width: 1.w,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const HubWeatherWidget(),
          Row(
            children: [
              IconButton(
                onPressed: () => context.goNamed(AppRoutes.notifications),
                icon: Icon(
                  LucideIcons.bell,
                  size: 24.sp,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              IconButton(
                onPressed: () => context.goNamed(AppRoutes.settings),
                icon: Icon(
                  LucideIcons.settings,
                  size: 24.sp,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
