import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import 'kit_bottom_nav.dart';

@KitPreview(group: 'KitBottomNav', name: 'mặc định')
Widget kitBottomNavDefault() => KitBottomNav(
  selectedIndex: 0,
  onSelected: (_) {},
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
      label: 'Tài khoản',
    ),
  ],
);

@KitPreview(group: 'KitBottomNav', name: 'có badge và vô hiệu')
Widget kitBottomNavBadges() => KitBottomNav(
  selectedIndex: 1,
  onSelected: (_) {},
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
      label: 'Hộp thư',
      badgeCount: 5,
    ),
    KitNavDestination(
      icon: Icon(Icons.settings_outlined),
      label: 'Cài đặt',
      enabled: false,
    ),
  ],
);

@KitPreview(group: 'KitBottomNav', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitBottomNavLargeText() => KitBottomNav(
  selectedIndex: 0,
  onSelected: (_) {},
  destinations: const [
    KitNavDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: 'Trang chủ',
      badgeCount: 9,
    ),
    KitNavDestination(
      icon: Icon(Icons.explore_outlined),
      selectedIcon: Icon(Icons.explore),
      label: 'Khám phá',
    ),
    KitNavDestination(
      icon: Icon(Icons.person_outline),
      selectedIcon: Icon(Icons.person),
      label: 'Hồ sơ',
    ),
  ],
);
