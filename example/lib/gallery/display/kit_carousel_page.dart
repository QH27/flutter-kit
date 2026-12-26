import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử [KitCarousel] ở chế độ kích thước cố định và trọng số.
class KitCarouselPage extends StatefulWidget {
  const KitCarouselPage({super.key});

  @override
  State<KitCarouselPage> createState() => _KitCarouselPageState();
}

class _KitCarouselPageState extends State<KitCarouselPage> {
  final CarouselController _controller = CarouselController();
  int _activeIndex = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showTapped(BuildContext context, int index) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Đã chạm mục ${index + 1}')));
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colorScheme = context.colorScheme;
    final items = [
      (
        'Khám phá 1',
        colorScheme.primaryContainer,
        colorScheme.onPrimaryContainer,
      ),
      (
        'Khám phá 2',
        colorScheme.secondaryContainer,
        colorScheme.onSecondaryContainer,
      ),
      (
        'Khám phá 3',
        colorScheme.tertiaryContainer,
        colorScheme.onTertiaryContainer,
      ),
      (
        'Khám phá 4',
        colorScheme.surfaceContainerHighest,
        colorScheme.onSurface,
      ),
    ];

    return GalleryScaffold(
      title: 'KitCarousel',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text(
            'Kích thước cố định + chỉ báo (mục ${_activeIndex + 1}/${items.length})',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          KitCarousel(
            height: 180,
            itemExtent: 240,
            controller: _controller,
            showIndicator: true,
            indicatorSemanticsBuilder: (current, total) =>
                'Đang xem mục ${current + 1} trên $total',
            onIndexChanged: (index) => setState(() => _activeIndex = index),
            onTap: (index) => _showTapped(context, index),
            children: [
              for (final (title, bg, fg) in items)
                ColoredBox(
                  color: bg,
                  child: Center(
                    child: Text(
                      title,
                      style: context.textTheme.titleMedium?.copyWith(color: fg),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.sm,
            runSpacing: spacing.sm,
            children: [
              for (var i = 0; i < items.length; i++)
                KitButton(
                  label: 'Mục ${i + 1}',
                  variant: KitButtonVariant.outlined,
                  onPressed: () => _controller.animateToItem(
                    i,
                    duration: context.durations.normal,
                  ),
                ),
            ],
          ),
          SizedBox(height: spacing.lg),
          Text(
            'Theo tỷ lệ trọng số [3, 2, 1]',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          KitCarousel(
            height: 160,
            flexWeights: const [3, 2, 1],
            onTap: (index) => _showTapped(context, index),
            children: [
              for (final (title, bg, fg) in items)
                ColoredBox(
                  color: bg,
                  child: Center(
                    child: Text(
                      title,
                      style: context.textTheme.titleMedium?.copyWith(color: fg),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
