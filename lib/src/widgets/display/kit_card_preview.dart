import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_card.dart';

@KitPreview(group: 'KitCard', name: 'biến thể')
Widget kitCardVariants() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.spacing.sm,
      children: const [
        KitCard(child: Text('Thẻ nổi (elevated)')),
        KitCard(
          variant: KitCardVariant.filled,
          child: Text('Thẻ nền đầy (filled)'),
        ),
        KitCard(
          variant: KitCardVariant.outlined,
          child: Text('Thẻ có viền (outlined)'),
        ),
      ],
    ),
  ),
);

@KitPreview(group: 'KitCard', name: 'tương tác và vô hiệu')
Widget kitCardInteractive() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.spacing.sm,
      children: [
        KitCard(
          variant: KitCardVariant.outlined,
          semanticsLabel: 'Mở chi tiết đơn hàng',
          onTap: () {},
          child: const Text('Chạm để xem chi tiết'),
        ),
        KitCard(
          variant: KitCardVariant.filled,
          enabled: false,
          onTap: () {},
          child: const Text('Thẻ đang bị vô hiệu'),
        ),
      ],
    ),
  ),
);

@KitPreview(group: 'KitCard', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitCardLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitCard(
      variant: KitCardVariant.outlined,
      onTap: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        spacing: context.spacing.xs,
        children: [
          Text('Đơn hàng #1024', style: context.textTheme.titleMedium),
          const Text('Tổng thanh toán đã bao gồm phí vận chuyển.'),
        ],
      ),
    ),
  ),
);
