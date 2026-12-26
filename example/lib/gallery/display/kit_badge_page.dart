import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử các biến thể và tông màu của [KitBadge].
class KitBadgePage extends StatefulWidget {
  const KitBadgePage({super.key});

  @override
  State<KitBadgePage> createState() => _KitBadgePageState();
}

class _KitBadgePageState extends State<KitBadgePage> {
  int _count = 3;
  bool _showZero = false;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitBadge',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Tông màu ngữ nghĩa', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.sm,
            runSpacing: spacing.sm,
            children: const [
              KitBadge(label: 'Lỗi', tone: KitBadgeTone.error),
              KitBadge(label: 'Chính', tone: KitBadgeTone.primary),
              KitBadge(label: 'Thành công', tone: KitBadgeTone.success),
              KitBadge(label: 'Cảnh báo', tone: KitBadgeTone.warning),
              KitBadge(label: 'Trung tính', tone: KitBadgeTone.neutral),
            ],
          ),
          SizedBox(height: spacing.lg),
          Text('Gắn trên biểu tượng', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.lg,
            runSpacing: spacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              KitBadge(
                count: _count,
                showZero: _showZero,
                semanticsLabel: '$_count thông báo chưa đọc',
                child: const Icon(Icons.notifications_outlined),
              ),
              const KitBadge(
                count: 150,
                maxCount: 99,
                tone: KitBadgeTone.primary,
                child: Icon(Icons.mail_outline),
              ),
              const KitBadge(
                isDot: true,
                tone: KitBadgeTone.success,
                child: Icon(Icons.cloud_done_outlined),
              ),
            ],
          ),
          SizedBox(height: spacing.md),
          Wrap(
            spacing: spacing.sm,
            runSpacing: spacing.sm,
            children: [
              KitButton(
                label: 'Giảm',
                variant: KitButtonVariant.outlined,
                onPressed: _count > 0 ? () => setState(() => _count--) : null,
              ),
              KitButton(
                label: 'Tăng',
                onPressed: () => setState(() => _count++),
              ),
            ],
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Hiển thị khi count = 0'),
            value: _showZero,
            onChanged: (value) => setState(() => _showZero = value),
          ),
        ],
      ),
    );
  }
}
