import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/l10n/app_localizations.dart';
import 'gallery_settings.dart';

/// Khung chung của mọi trang gallery, có thanh công tắc sáng/tối, giảm chuyển
/// động và cỡ chữ ở cuối màn hình.
class GalleryScaffold extends StatelessWidget {
  const GalleryScaffold({super.key, required this.title, required this.body});

  final String title;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: context.breakpoints.medium),
            child: body,
          ),
        ),
      ),
      bottomNavigationBar: const _SettingsBar(),
    );
  }
}

/// Hiện giá trị đang có hiệu lực, kể cả khi giá trị đó đến từ cài đặt máy.
class _SettingsBar extends ConsumerWidget {
  const _SettingsBar();

  static const _textScales = [1.0, 1.5, 2.0];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Material(
      color: context.colorScheme.surfaceContainer,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.all(context.spacing.sm),
          child: Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: context.spacing.sm,
            runSpacing: context.spacing.xs,
            children: [
              FilterChip(
                label: Text(l10n.galleryDarkTheme),
                selected:
                    MediaQuery.platformBrightnessOf(context) == Brightness.dark,
                onSelected: (selected) => ref
                    .read(gallerySettingsProvider.notifier)
                    .setBrightness(
                      selected ? Brightness.dark : Brightness.light,
                    ),
              ),
              FilterChip(
                label: Text(l10n.galleryReduceMotion),
                selected: context.reduceMotion,
                onSelected: (selected) => ref
                    .read(gallerySettingsProvider.notifier)
                    .setReduceMotion(selected),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: context.spacing.sm,
                children: [
                  Icon(Icons.format_size, semanticLabel: l10n.galleryTextScale),
                  Flexible(
                    child: SegmentedButton<double>(
                      showSelectedIcon: false,
                      segments: [
                        for (final scale in _textScales)
                          ButtonSegment(value: scale, label: Text('$scale')),
                      ],
                      selected: {MediaQuery.textScalerOf(context).scale(1)},
                      onSelectionChanged: (selected) => ref
                          .read(gallerySettingsProvider.notifier)
                          .setTextScaler(TextScaler.linear(selected.single)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
