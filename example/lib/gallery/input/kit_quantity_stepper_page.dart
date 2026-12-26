import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử các trạng thái của [KitQuantityStepper].
class KitQuantityStepperPage extends StatefulWidget {
  const KitQuantityStepperPage({super.key});

  @override
  State<KitQuantityStepperPage> createState() => _KitQuantityStepperPageState();
}

class _KitQuantityStepperPageState extends State<KitQuantityStepperPage> {
  int _quantity = 2;
  int _steppedQuantity = 10;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitQuantityStepper',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Tương tác mặc định', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Align(
            alignment: Alignment.centerLeft,
            child: KitQuantityStepper(
              value: _quantity,
              min: 0,
              max: 10,
              onChanged: (value) => setState(() => _quantity = value),
              decrementSemanticsLabel: 'Giảm số lượng',
              incrementSemanticsLabel: 'Tăng số lượng',
            ),
          ),
          SizedBox(height: spacing.lg),
          Text(
            'Bước nhảy tuỳ chỉnh (step: 5)',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          Align(
            alignment: Alignment.centerLeft,
            child: KitQuantityStepper(
              value: _steppedQuantity,
              min: 0,
              max: 23,
              step: 5,
              onChanged: (value) => setState(() => _steppedQuantity = value),
              decrementSemanticsLabel: 'Giảm 5 đơn vị',
              incrementSemanticsLabel: 'Tăng 5 đơn vị',
            ),
          ),
          SizedBox(height: spacing.lg),
          Text('Ở giới hạn', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.md,
            runSpacing: spacing.sm,
            children: [
              KitQuantityStepper(
                value: 0,
                min: 0,
                max: 5,
                onChanged: (_) {},
                decrementSemanticsLabel: 'Giảm số lượng',
                incrementSemanticsLabel: 'Tăng số lượng',
              ),
              KitQuantityStepper(
                value: 5,
                min: 0,
                max: 5,
                onChanged: (_) {},
                decrementSemanticsLabel: 'Giảm số lượng',
                incrementSemanticsLabel: 'Tăng số lượng',
              ),
            ],
          ),
          SizedBox(height: spacing.lg),
          Text('Vô hiệu', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Align(
            alignment: Alignment.centerLeft,
            child: KitQuantityStepper(
              value: 3,
              enabled: false,
              onChanged: (_) {},
              decrementSemanticsLabel: 'Giảm số lượng',
              incrementSemanticsLabel: 'Tăng số lượng',
            ),
          ),
        ],
      ),
    );
  }
}
