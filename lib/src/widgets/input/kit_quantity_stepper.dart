import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Bộ chọn số lượng tăng giảm theo bước, có giới hạn trên dưới.
class KitQuantityStepper extends StatelessWidget {
  const KitQuantityStepper({
    super.key,
    required this.value,
    required this.onChanged,
    required this.decrementSemanticsLabel,
    required this.incrementSemanticsLabel,
    this.min = 0,
    this.max = 99,
    this.step = 1,
    this.enabled = true,
  }) : assert(min <= max, 'min không được lớn hơn max.'),
       assert(step > 0, 'step phải lớn hơn 0.');

  final int value;
  final ValueChanged<int>? onChanged;
  final String decrementSemanticsLabel;
  final String incrementSemanticsLabel;
  final int min;
  final int max;
  final int step;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final callback = onChanged;
    final canDecrement = enabled && callback != null && value > min;
    final canIncrement = enabled && callback != null && value < max;

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: context.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(context.radii.md),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            constraints: const BoxConstraints(
              minWidth: kMinInteractiveDimension,
              minHeight: kMinInteractiveDimension,
            ),
            icon: const Icon(Icons.remove),
            tooltip: decrementSemanticsLabel,
            onPressed: canDecrement
                ? () => callback((value - step).clamp(min, max))
                : null,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: context.spacing.lg),
              child: Semantics(
                liveRegion: true,
                child: Text(
                  '$value',
                  textAlign: TextAlign.center,
                  style: context.textTheme.titleMedium,
                ),
              ),
            ),
          ),
          IconButton(
            constraints: const BoxConstraints(
              minWidth: kMinInteractiveDimension,
              minHeight: kMinInteractiveDimension,
            ),
            icon: const Icon(Icons.add),
            tooltip: incrementSemanticsLabel,
            onPressed: canIncrement
                ? () => callback((value + step).clamp(min, max))
                : null,
          ),
        ],
      ),
    );
  }
}
