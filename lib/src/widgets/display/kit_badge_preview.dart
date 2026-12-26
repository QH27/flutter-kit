import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_badge.dart';

@KitPreview(group: 'KitBadge', name: 'tông màu')
Widget kitBadgeTones() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: Wrap(
      spacing: context.spacing.md,
      runSpacing: context.spacing.sm,
      children: const [
        KitBadge(label: 'Lỗi', tone: KitBadgeTone.error),
        KitBadge(label: 'Chính', tone: KitBadgeTone.primary),
        KitBadge(label: 'Đạt', tone: KitBadgeTone.success),
        KitBadge(label: 'Cảnh báo', tone: KitBadgeTone.warning),
        KitBadge(label: 'Trung tính', tone: KitBadgeTone.neutral),
      ],
    ),
  ),
);

@KitPreview(group: 'KitBadge', name: 'gắn trên biểu tượng')
Widget kitBadgeOverlay() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: Wrap(
      spacing: context.spacing.lg,
      children: const [
        KitBadge(count: 5, child: Icon(Icons.notifications_outlined)),
        KitBadge(count: 128, child: Icon(Icons.mail_outline)),
        KitBadge(isDot: true, child: Icon(Icons.chat_bubble_outline)),
      ],
    ),
  ),
);

@KitPreview(group: 'KitBadge', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitBadgeLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const Wrap(
      spacing: 16,
      runSpacing: 8,
      children: [
        KitBadge(count: 99, child: Icon(Icons.notifications_outlined)),
        KitBadge(label: 'Mới', tone: KitBadgeTone.primary),
      ],
    ),
  ),
);
