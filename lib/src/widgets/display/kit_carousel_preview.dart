import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_carousel.dart';

@KitPreview(group: 'KitCarousel', name: 'kích thước cố định có chỉ báo')
Widget kitCarouselFixed() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitCarousel(
      height: 160,
      itemExtent: 220,
      showIndicator: true,
      indicatorSemanticsBuilder: (current, total) =>
          'Mục ${current + 1} trên $total',
      children: [
        _PreviewSlide(
          title: 'Khám phá 1',
          backgroundColor: context.colorScheme.primaryContainer,
          foregroundColor: context.colorScheme.onPrimaryContainer,
        ),
        _PreviewSlide(
          title: 'Khám phá 2',
          backgroundColor: context.colorScheme.secondaryContainer,
          foregroundColor: context.colorScheme.onSecondaryContainer,
        ),
        _PreviewSlide(
          title: 'Khám phá 3',
          backgroundColor: context.colorScheme.tertiaryContainer,
          foregroundColor: context.colorScheme.onTertiaryContainer,
        ),
      ],
    ),
  ),
);

@KitPreview(group: 'KitCarousel', name: 'theo tỷ lệ trọng số')
Widget kitCarouselWeighted() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitCarousel(
      height: 160,
      flexWeights: const [3, 2, 1],
      children: [
        _PreviewSlide(
          title: 'Nổi bật',
          backgroundColor: context.colorScheme.primaryContainer,
          foregroundColor: context.colorScheme.onPrimaryContainer,
        ),
        _PreviewSlide(
          title: 'Phổ biến',
          backgroundColor: context.colorScheme.secondaryContainer,
          foregroundColor: context.colorScheme.onSecondaryContainer,
        ),
        _PreviewSlide(
          title: 'Mới về',
          backgroundColor: context.colorScheme.tertiaryContainer,
          foregroundColor: context.colorScheme.onTertiaryContainer,
        ),
        _PreviewSlide(
          title: 'Gợi ý',
          backgroundColor: context.colorScheme.surfaceContainerHighest,
          foregroundColor: context.colorScheme.onSurface,
        ),
      ],
    ),
  ),
);

@KitPreview(group: 'KitCarousel', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitCarouselLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: KitCarousel(
      height: 180,
      itemExtent: 200,
      showIndicator: true,
      children: [
        _PreviewSlide(
          title: 'Ưu đãi',
          backgroundColor: context.colorScheme.primaryContainer,
          foregroundColor: context.colorScheme.onPrimaryContainer,
        ),
        _PreviewSlide(
          title: 'Bộ sưu tập',
          backgroundColor: context.colorScheme.secondaryContainer,
          foregroundColor: context.colorScheme.onSecondaryContainer,
        ),
      ],
    ),
  ),
);

class _PreviewSlide extends StatelessWidget {
  const _PreviewSlide({
    required this.title,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  final String title;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: backgroundColor,
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(context.spacing.md),
          child: Text(
            title,
            style: context.textTheme.titleMedium?.copyWith(
              color: foregroundColor,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
