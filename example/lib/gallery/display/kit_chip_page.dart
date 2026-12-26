import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử 4 biến thể của [KitChip].
class KitChipPage extends StatefulWidget {
  const KitChipPage({super.key});

  @override
  State<KitChipPage> createState() => _KitChipPageState();
}

class _KitChipPageState extends State<KitChipPage> {
  final Set<String> _filters = {'Mới nhất'};
  String _choice = 'Tiêu chuẩn';
  final List<String> _tags = ['Dart', 'Flutter', 'Material 3'];

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitChip',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Action', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.sm,
            runSpacing: spacing.sm,
            children: [
              KitChip.action(
                label: 'Đặt lịch',
                avatar: const Icon(Icons.event_outlined),
                onPressed: () => _showMessage(context, 'Đã bấm Đặt lịch'),
              ),
              KitChip.action(
                label: 'Vô hiệu',
                enabled: false,
                onPressed: () {},
              ),
            ],
          ),
          SizedBox(height: spacing.lg),
          Text('Filter (chọn nhiều)', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.sm,
            runSpacing: spacing.sm,
            children: [
              for (final item in ['Mới nhất', 'Giảm giá', 'Miễn phí ship'])
                KitChip.filter(
                  label: item,
                  selected: _filters.contains(item),
                  onSelected: (value) => setState(() {
                    if (value) {
                      _filters.add(item);
                    } else {
                      _filters.remove(item);
                    }
                  }),
                ),
            ],
          ),
          SizedBox(height: spacing.lg),
          Text('Choice (chọn một)', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.sm,
            runSpacing: spacing.sm,
            children: [
              for (final option in ['Tiết kiệm', 'Tiêu chuẩn', 'Hỏa tốc'])
                KitChip.choice(
                  label: option,
                  selected: _choice == option,
                  onSelected: (selected) {
                    if (selected) setState(() => _choice = option);
                  },
                ),
            ],
          ),
          SizedBox(height: spacing.lg),
          Text('Input (có thể xóa)', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.sm,
            runSpacing: spacing.sm,
            children: [
              for (final tag in _tags)
                KitChip.input(
                  label: tag,
                  deleteButtonTooltipMessage: 'Xóa $tag',
                  onDeleted: () => setState(() => _tags.remove(tag)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
