import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử [KitBottomNav] với badge, ẩn nhãn và mục bị vô hiệu.
class KitBottomNavPage extends StatefulWidget {
  const KitBottomNavPage({super.key});

  @override
  State<KitBottomNavPage> createState() => _KitBottomNavPageState();
}

class _KitBottomNavPageState extends State<KitBottomNavPage> {
  int _basicIndex = 0;
  int _badgeIndex = 1;
  int _labelBehaviorIndex = 0;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitBottomNav',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Cơ bản', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Card(
            clipBehavior: Clip.antiAlias,
            child: KitBottomNav(
              selectedIndex: _basicIndex,
              onSelected: (index) => setState(() => _basicIndex = index),
              destinations: const [
                KitNavDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Trang chủ',
                ),
                KitNavDestination(
                  icon: Icon(Icons.search_outlined),
                  selectedIcon: Icon(Icons.search),
                  label: 'Khám phá',
                ),
                KitNavDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: 'Hồ sơ',
                ),
              ],
            ),
          ),
          SizedBox(height: spacing.lg),
          Text('Badge và mục bị vô hiệu', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Card(
            clipBehavior: Clip.antiAlias,
            child: KitBottomNav(
              selectedIndex: _badgeIndex,
              onSelected: (index) => setState(() => _badgeIndex = index),
              destinations: const [
                KitNavDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Trang chủ',
                  showBadgeDot: true,
                ),
                KitNavDestination(
                  icon: Icon(Icons.notifications_outlined),
                  selectedIcon: Icon(Icons.notifications),
                  label: 'Thông báo',
                  badgeCount: 120,
                ),
                KitNavDestination(
                  icon: Icon(Icons.mail_outline),
                  selectedIcon: Icon(Icons.mail),
                  label: 'Tin nhắn',
                  badgeCount: 4,
                ),
                KitNavDestination(
                  icon: Icon(Icons.lock_outline),
                  label: 'Khóa',
                  enabled: false,
                ),
              ],
            ),
          ),
          SizedBox(height: spacing.lg),
          Text(
            'Chỉ hiện nhãn mục đang chọn',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          Card(
            clipBehavior: Clip.antiAlias,
            child: KitBottomNav(
              selectedIndex: _labelBehaviorIndex,
              labelBehavior:
                  NavigationDestinationLabelBehavior.onlyShowSelected,
              onSelected: (index) =>
                  setState(() => _labelBehaviorIndex = index),
              destinations: const [
                KitNavDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard),
                  label: 'Tổng quan',
                ),
                KitNavDestination(
                  icon: Icon(Icons.analytics_outlined),
                  selectedIcon: Icon(Icons.analytics),
                  label: 'Thống kê',
                ),
                KitNavDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings),
                  label: 'Cài đặt',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
