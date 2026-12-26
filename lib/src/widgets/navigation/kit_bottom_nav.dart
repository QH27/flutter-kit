import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Mô tả một mục điều hướng trong [KitBottomNav].
class KitNavDestination {
  const KitNavDestination({
    required this.icon,
    this.selectedIcon,
    required this.label,
    this.tooltip,
    this.badgeCount,
    this.showBadgeDot = false,
    this.badgeMaxCount = 99,
    this.enabled = true,
  }) : assert(
         badgeCount == null || badgeCount >= 0,
         'badgeCount không được âm.',
       ),
       assert(badgeMaxCount > 0, 'badgeMaxCount phải lớn hơn 0.');

  final Widget icon;
  final Widget? selectedIcon;
  final String label;
  final String? tooltip;
  final int? badgeCount;
  final bool showBadgeDot;
  final int badgeMaxCount;
  final bool enabled;
}

/// Thanh điều hướng dưới cùng theo Material 3, hỗ trợ badge và giảm chuyển động.
class KitBottomNav extends StatelessWidget {
  const KitBottomNav({
    super.key,
    required this.selectedIndex,
    required this.destinations,
    required this.onSelected,
    this.labelBehavior,
    this.backgroundColor,
    this.indicatorColor,
    this.elevation,
    this.height,
  }) : assert(destinations.length >= 2, 'destinations phải có ít nhất 2 mục.'),
       assert(
         selectedIndex >= 0 && selectedIndex < destinations.length,
         'selectedIndex phải nằm trong phạm vi destinations.',
       );

  final int selectedIndex;
  final List<KitNavDestination> destinations;
  final ValueChanged<int> onSelected;
  final NavigationDestinationLabelBehavior? labelBehavior;
  final Color? backgroundColor;
  final Color? indicatorColor;
  final double? elevation;
  final double? height;

  Widget _wrapBadge(
    BuildContext context,
    KitNavDestination destination,
    Widget iconWidget,
  ) {
    final colorScheme = context.colorScheme;
    if (destination.badgeCount case final count? when count > 0) {
      return Badge.count(
        count: count,
        maxCount: destination.badgeMaxCount,
        backgroundColor: colorScheme.error,
        textColor: colorScheme.onError,
        child: iconWidget,
      );
    }
    if (destination.showBadgeDot) {
      return Badge(backgroundColor: colorScheme.error, child: iconWidget);
    }
    return iconWidget;
  }

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onSelected,
      animationDuration: context.durations.normal,
      labelBehavior: labelBehavior,
      backgroundColor: backgroundColor,
      indicatorColor: indicatorColor,
      elevation: elevation,
      height: height,
      destinations: [
        for (final destination in destinations)
          NavigationDestination(
            icon: _wrapBadge(context, destination, destination.icon),
            selectedIcon: switch (destination.selectedIcon) {
              final selectedIcon? => _wrapBadge(
                context,
                destination,
                selectedIcon,
              ),
              null => null,
            },
            label: destination.label,
            tooltip: destination.tooltip,
            enabled: destination.enabled,
          ),
      ],
    );
  }
}
