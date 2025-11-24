part of '../pages/home_page.dart';

enum _ViewMode { list, grid }

class _DevicesSection extends StatelessWidget {
  _DevicesSection();

  final _viewMode = ValueNotifier<_ViewMode>(_ViewMode.grid);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [_buildTitle(context), _buildViewModeToggle()],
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
