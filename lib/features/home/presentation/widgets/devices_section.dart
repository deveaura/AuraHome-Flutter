part of '../pages/home_page.dart';

enum _ViewMode { list, grid }

class _DevicesSection extends StatelessWidget {
  _DevicesSection();

  final _viewMode = ValueNotifier<_ViewMode>(_ViewMode.list);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (_, current) => current.maybeWhen(
        fetchingDevices: () => true,
        devicesError: (_) => true,
        fetchedDevices: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        return Skeletonizer(
          enabled: state.maybeWhen(
            fetchingDevices: () => true,
            orElse: () => false,
          ),
          child: Column(
            spacing: 16.h,
            children: [
              _buildSectionHeader(context),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => context.read<HomeCubit>().fetchDevices(),
                  child: _buildSectionContent(context, state),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(BuildContext context) {
    return Skeleton.keep(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [_buildTitle(context), _buildViewModeToggle()],
      ),
    );
  }

  Widget _buildSectionContent(BuildContext context, HomeState state) {
    final isLoading = state.maybeWhen(
      fetchingDevices: () => true,
      orElse: () => false,
    );

    final errorMessage = state.maybeWhen(
      devicesError: (message) => message,
      orElse: () => null,
    );

    final List<Device> devices = state.maybeWhen(
      fetchedDevices: (devices) => devices,
      fetchingDevices: () => getMockDevices(),
      orElse: () => [],
    );

    return ListenableBuilder(
      listenable: _viewMode,
      builder: (context, child) {
        if (errorMessage != null) {
          return _buildErrorWidget(errorMessage, context);
        } else if (devices.isEmpty) {
          return _buildNoDevicesWidget(context);
        } else if (_viewMode.value == _ViewMode.grid) {
          return _buildGridView(devices, isLoading);
        } else if (_viewMode.value == _ViewMode.list) {
          return _buildListView(devices, isLoading);
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }

  Text _buildTitle(BuildContext context) {
    return Text(
      AppStrings.devices,
      style: AppStyles.f20w600.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Widget _buildViewModeToggle() {
    return ListenableBuilder(
      listenable: _viewMode,
      builder: (context, child) => Container(
        padding: EdgeInsets.all(4.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
        ),
        child: Row(
          spacing: 4.sp,
          children: [
            _buildGridViewButton(context),
            _buildListViewButton(context),
          ],
        ),
      ),
    );
  }

  _ViewModeIconButton _buildGridViewButton(BuildContext context) {
    return _ViewModeIconButton(
      icon: LucideIcons.grid3x3,
      isSelected: _viewMode.value == _ViewMode.grid,
      onPressed: () => _viewMode.value = _ViewMode.grid,
    );
  }

  _ViewModeIconButton _buildListViewButton(BuildContext context) {
    return _ViewModeIconButton(
      icon: LucideIcons.list,
      isSelected: _viewMode.value == _ViewMode.list,
      onPressed: () => _viewMode.value = _ViewMode.list,
    );
  }

  ListView _buildListView(List<Device> devices, bool isLoading) {
    return ListView.separated(
      itemCount: devices.length,
      itemBuilder: (context, index) {
        final widget = _DeviceCard(
          device: devices[index],
          viewMode: _viewMode.value,
        );
        if (isLoading) {
          return widget;
        }
        return widget.animateEntrance(
          delay: Duration(milliseconds: index * 100),
        );
      },
      separatorBuilder: (context, index) {
        return SizedBox(height: 16.h);
      },
    );
  }

  GridView _buildGridView(List<Device> devices, bool isLoading) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 160.w,
        mainAxisSpacing: 16.h,
        crossAxisSpacing: 16.w,
        childAspectRatio: 1,
      ),
      itemCount: devices.length,
      itemBuilder: (context, index) {
        final widget = _DeviceCard(
          device: devices[index],
          viewMode: _viewMode.value,
        );
        if (isLoading) {
          return widget;
        }
        return widget.animateEntrance(
          delay: Duration(milliseconds: index * 100),
        );
      },
    );
  }

  Column _buildNoDevicesWidget(BuildContext context) {
    return Column(
      children: [
        Icon(
          LucideIcons.chartNoAxesGantt,
          size: 48.sp,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
        ),
        Text(
          AppStrings.noDevicesRegistered,
          style: AppStyles.f14w400.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Text _buildErrorWidget(String errorMessage, BuildContext context) {
    return Text(
      errorMessage,
      style: AppStyles.f14w400.copyWith(
        color: Theme.of(context).colorScheme.error,
      ),
    );
  }
}

class _ViewModeIconButton extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback onPressed;

  const _ViewModeIconButton({
    required this.icon,
    required this.isSelected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      style: IconButton.styleFrom(
        minimumSize: Size.zero,
        padding: EdgeInsets.all(6.r),
        backgroundColor: isSelected
            ? Theme.of(context).colorScheme.surface
            : null,
        overlayColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      icon: Icon(
        icon,
        size: 16.sp,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}
