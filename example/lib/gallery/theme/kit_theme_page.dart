import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_localizations.dart';
import '../gallery_scaffold.dart';

/// Trang xem các token mà [KitTheme] gắn vào theme.
class KitThemePage extends StatelessWidget {
  const KitThemePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GalleryScaffold(
      title: 'KitTheme',
      body: ListView(
        padding: EdgeInsets.all(context.spacing.md),
        children: [
          _Section(title: l10n.themeColors, child: const _Colors()),
          _Section(title: l10n.themeTypography, child: const _Typography()),
          _Section(title: l10n.themeSpacing, child: const _Spacing()),
          _Section(title: l10n.themeRadii, child: const _Radii()),
          _Section(title: l10n.themeDurations, child: const _Durations()),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: [
          Text(title, style: context.textTheme.titleLarge),
          child,
        ],
      ),
    );
  }
}

class _Colors extends StatelessWidget {
  const _Colors();

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final colors = context.colors;
    final roles = [
      ('primary', scheme.primary, scheme.onPrimary),
      ('primaryContainer', scheme.primaryContainer, scheme.onPrimaryContainer),
      ('secondary', scheme.secondary, scheme.onSecondary),
      (
        'secondaryContainer',
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
      ),
      ('tertiary', scheme.tertiary, scheme.onTertiary),
      (
        'tertiaryContainer',
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
      ('error', scheme.error, scheme.onError),
      ('errorContainer', scheme.errorContainer, scheme.onErrorContainer),
      ('success', colors.success, colors.onSuccess),
      ('successContainer', colors.successContainer, colors.onSuccessContainer),
      ('warning', colors.warning, colors.onWarning),
      ('warningContainer', colors.warningContainer, colors.onWarningContainer),
      ('surfaceContainer', scheme.surfaceContainer, scheme.onSurface),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (name, background, foreground) in roles)
          ColoredBox(
            color: background,
            child: Padding(
              padding: EdgeInsets.all(context.spacing.sm),
              child: Text(name, style: TextStyle(color: foreground)),
            ),
          ),
      ],
    );
  }
}

class _Typography extends StatelessWidget {
  const _Typography();

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    final styles = [
      ('displayLarge', text.displayLarge),
      ('displayMedium', text.displayMedium),
      ('displaySmall', text.displaySmall),
      ('headlineLarge', text.headlineLarge),
      ('headlineMedium', text.headlineMedium),
      ('headlineSmall', text.headlineSmall),
      ('titleLarge', text.titleLarge),
      ('titleMedium', text.titleMedium),
      ('titleSmall', text.titleSmall),
      ('bodyLarge', text.bodyLarge),
      ('bodyMedium', text.bodyMedium),
      ('bodySmall', text.bodySmall),
      ('labelLarge', text.labelLarge),
      ('labelMedium', text.labelMedium),
      ('labelSmall', text.labelSmall),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [for (final (name, style) in styles) Text(name, style: style)],
    );
  }
}

class _Spacing extends StatelessWidget {
  const _Spacing();

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final values = [
      ('xs', spacing.xs),
      ('sm', spacing.sm),
      ('md', spacing.md),
      ('lg', spacing.lg),
      ('xl', spacing.xl),
    ];
    return Column(
      spacing: spacing.sm,
      children: [
        for (final (name, value) in values)
          Row(
            spacing: spacing.sm,
            children: [
              ColoredBox(
                color: context.colorScheme.primary,
                child: SizedBox(width: value, height: spacing.md),
              ),
              Text('$name ${value.round()}'),
            ],
          ),
      ],
    );
  }
}

class _Radii extends StatelessWidget {
  const _Radii();

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final radii = context.radii;
    final values = [
      ('xs', radii.xs),
      ('sm', radii.sm),
      ('md', radii.md),
      ('lg', radii.lg),
      ('xl', radii.xl),
    ];
    return Wrap(
      spacing: context.spacing.sm,
      runSpacing: context.spacing.sm,
      children: [
        for (final (name, value) in values)
          DecoratedBox(
            decoration: BoxDecoration(
              color: scheme.secondaryContainer,
              borderRadius: BorderRadius.circular(value),
            ),
            child: Padding(
              padding: EdgeInsets.all(context.spacing.lg),
              child: Text(
                '$name ${value.round()}',
                style: TextStyle(color: scheme.onSecondaryContainer),
              ),
            ),
          ),
      ],
    );
  }
}

/// Mỗi thời lượng một chấm tròn, bấm nút thì chạy từ đầu này sang đầu kia.
///
/// Khi giảm chuyển động, mọi thời lượng là 0 ms và chấm tròn nhảy thẳng tới
/// đích.
class _Durations extends StatefulWidget {
  const _Durations();

  @override
  State<_Durations> createState() => _DurationsState();
}

class _DurationsState extends State<_Durations> {
  bool _atEnd = false;

  @override
  Widget build(BuildContext context) {
    final durations = context.durations;
    final values = [
      ('fast', durations.fast),
      ('normal', durations.normal),
      ('slow', durations.slow),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.spacing.sm,
      children: [
        for (final (name, duration) in values) ...[
          Text('$name ${duration.inMilliseconds} ms'),
          AnimatedAlign(
            alignment: _atEnd
                ? AlignmentDirectional.centerEnd
                : AlignmentDirectional.centerStart,
            duration: duration,
            child: Icon(Icons.circle, color: context.colorScheme.primary),
          ),
        ],
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: FilledButton(
            onPressed: () => setState(() => _atEnd = !_atEnd),
            child: Text(AppLocalizations.of(context).themePlay),
          ),
        ),
      ],
    );
  }
}
