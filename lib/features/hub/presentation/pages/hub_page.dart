import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../home/presentation/pages/home_page.dart';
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

  @override
  void initState() {
    super.initState();
    final initial = context.read<HubCubit>().state.pageIndex;
    _pageController = PageController(initialPage: initial);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color navbarIndicatorColor;
    final Color navbarSelectedIndicatorColor;

    if (Theme.brightnessOf(context) == Brightness.dark) {
      navbarIndicatorColor = Theme.of(context).colorScheme.surface;
      navbarSelectedIndicatorColor = Theme.of(context).colorScheme.secondary;
    } else {
      navbarIndicatorColor = Theme.of(context).colorScheme.surface;
      navbarSelectedIndicatorColor = Theme.of(context).colorScheme.primary;
    }
    return BlocBuilder<HubCubit, HubState>(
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
                    children: const [
                      HomePage(),
                      ProfilePage(),
                      _PlaceholderPage(title: "Subscription"),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: state.pageIndex,
            indicatorColor: navbarSelectedIndicatorColor,
            backgroundColor: navbarIndicatorColor,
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
                label: 'Home',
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
                label: 'Profile',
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
                label: 'Subscription',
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
    return Padding(
      padding: EdgeInsetsDirectional.only(start: 20.w, end: 10.w, top: 16.h),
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

class _PlaceholderPage extends StatelessWidget {
  final String title;
  const _PlaceholderPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("$title - Coming Soon", style: AppStyles.f20w700),
    );
  }
}
