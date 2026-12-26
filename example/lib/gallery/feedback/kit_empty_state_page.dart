import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử [KitEmptyState] ở dạng cơ bản và có nút hành động.
class KitEmptyStatePage extends StatefulWidget {
  const KitEmptyStatePage({super.key});

  @override
  State<KitEmptyStatePage> createState() => _KitEmptyStatePageState();
}

class _KitEmptyStatePageState extends State<KitEmptyStatePage> {
  int _actionCount = 0;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitEmptyState',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Cơ bản', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Card(
            child: const KitEmptyState(
              icon: Icons.inbox_outlined,
              title: 'Chưa có thông báo',
              description: 'Thông báo mới sẽ xuất hiện tại đây.',
            ),
          ),
          SizedBox(height: spacing.lg),
          Text('Có nút hành động', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Card(
            child: KitEmptyState(
              icon: Icons.note_add_outlined,
              title: 'Chưa có ghi chú nào',
              description: 'Số lần bấm hành động: $_actionCount',
              actionLabel: 'Tạo ghi chú',
              onAction: () => setState(() => _actionCount++),
            ),
          ),
        ],
      ),
    );
  }
}
