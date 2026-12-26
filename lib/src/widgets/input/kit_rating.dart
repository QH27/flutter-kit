import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Hiển thị hoặc chọn điểm đánh giá bằng biểu tượng ngôi sao.
class KitRating extends StatelessWidget {
  const KitRating({
    super.key,
    required this.value,
    required this.semanticsLabel,
    this.onChanged,
    this.maxRating = 5,
    this.iconSize,
  }) : assert(maxRating >= 1, 'maxRating phải lớn hơn hoặc bằng 1.'),
       assert(
         value >= 0 && value <= maxRating,
         'value phải nằm trong [0, maxRating].',
       );

  final double value;
  final String semanticsLabel;
  final ValueChanged<int>? onChanged;
  final int maxRating;
  final double? iconSize;

  (IconData, Color) _resolveStar(BuildContext context, int index) {
    final activeColor = context.colors.warning;
    final emptyColor = context.colorScheme.outlineVariant;
    if (value >= index) {
      return (Icons.star_rounded, activeColor);
    }
    if (value >= index - 0.5) {
      return (Icons.star_half_rounded, activeColor);
    }
    return (Icons.star_outline_rounded, emptyColor);
  }

  @override
  Widget build(BuildContext context) {
    final callback = onChanged;
    if (callback != null) {
      return Semantics(
        label: semanticsLabel,
        child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (var i = 1; i <= maxRating; i++)
              switch (_resolveStar(context, i)) {
                (final icon, final color) => IconButton(
                  constraints: const BoxConstraints(
                    minWidth: kMinInteractiveDimension,
                    minHeight: kMinInteractiveDimension,
                  ),
                  icon: Icon(icon, size: iconSize, color: color),
                  tooltip: '$i/$maxRating',
                  onPressed: () => callback(i),
                ),
              },
          ],
        ),
      );
    }

    return Semantics(
      label: semanticsLabel,
      readOnly: true,
      excludeSemantics: true,
      child: Wrap(
        spacing: context.spacing.xs,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (var i = 1; i <= maxRating; i++)
            switch (_resolveStar(context, i)) {
              (final icon, final color) => Icon(
                icon,
                size: iconSize ?? context.spacing.lg,
                color: color,
              ),
            },
        ],
      ),
    );
  }
}
