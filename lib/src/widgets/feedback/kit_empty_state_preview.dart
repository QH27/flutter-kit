import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import 'kit_empty_state.dart';

@KitPreview(group: 'KitEmptyState', name: 'mặc định')
Widget kitEmptyStateDefault() => const KitEmptyState(
  icon: Icons.inbox_outlined,
  title: 'Chưa có dữ liệu',
  description: 'Các mục mới sẽ hiển thị tại đây.',
);

@KitPreview(group: 'KitEmptyState', name: 'có hành động')
Widget kitEmptyStateWithAction() => KitEmptyState(
  icon: Icons.inbox_outlined,
  title: 'Danh sách trống',
  description: 'Tạo mục đầu tiên để bắt đầu.',
  actionLabel: 'Tạo mới',
  onAction: () {},
);

@KitPreview(group: 'KitEmptyState', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitEmptyStateLargeText() => KitEmptyState(
  icon: Icons.inbox_outlined,
  title: 'Danh sách trống',
  description: 'Tạo mục đầu tiên để bắt đầu quản lý.',
  actionLabel: 'Tạo mới',
  onAction: () {},
);
