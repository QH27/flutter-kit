import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_chip.dart';

@KitPreview(group: 'KitChip', name: '4 biến thể')
Widget kitChipVariants() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: Wrap(
      spacing: context.spacing.sm,
      runSpacing: context.spacing.sm,
      children: [
        KitChip.action(
          label: 'Chia sẻ',
          avatar: const Icon(Icons.share_outlined),
          onPressed: () {},
        ),
        KitChip.filter(label: 'Còn hàng', selected: true, onSelected: (_) {}),
        KitChip.choice(label: 'Giao nhanh', selected: true, onSelected: (_) {}),
        KitChip.input(
          label: 'Flutter',
          onDeleted: () {},
          deleteButtonTooltipMessage: 'Xóa thẻ Flutter',
        ),
      ],
    ),
  ),
);

@KitPreview(group: 'KitChip', name: 'vô hiệu')
Widget kitChipDisabled() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: Wrap(
      spacing: context.spacing.sm,
      runSpacing: context.spacing.sm,
      children: [
        KitChip.action(label: 'Tạm khóa', enabled: false, onPressed: () {}),
        KitChip.filter(
          label: 'Đã chọn',
          selected: true,
          enabled: false,
          onSelected: (_) {},
        ),
        KitChip.input(label: 'Không thể xóa', enabled: false, onDeleted: () {}),
      ],
    ),
  ),
);

@KitPreview(group: 'KitChip', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitChipLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: Wrap(
      spacing: context.spacing.sm,
      runSpacing: context.spacing.sm,
      children: [
        KitChip.filter(label: 'Khuyến mãi', selected: true, onSelected: (_) {}),
        KitChip.input(label: 'Danh mục', onDeleted: () {}),
      ],
    ),
  ),
);
