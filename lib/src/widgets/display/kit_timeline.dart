import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Trạng thái của một mốc trong [KitTimeline].
enum KitTimelineStatus { completed, active, upcoming, error }

/// Dữ liệu mô tả một mốc sự kiện trong [KitTimeline].
class KitTimelineItem {
  const KitTimelineItem({
    required this.title,
    this.subtitle,
    this.timestamp,
    this.leading,
    this.content,
    this.status = KitTimelineStatus.upcoming,
  });

  final String title;
  final String? subtitle;
  final String? timestamp;
  final Widget? leading;
  final Widget? content;
  final KitTimelineStatus status;
}

/// Danh sách các mốc sự kiện sắp xếp theo trục thời gian dọc.
class KitTimeline extends StatelessWidget {
  const KitTimeline({
    super.key,
    required this.items,
    this.padding,
    this.emptyWidget,
  });

  final List<KitTimelineItem> items;
  final EdgeInsetsGeometry? padding;
  final Widget? emptyWidget;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return emptyWidget ?? const SizedBox.shrink();
    }

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < items.length; i++)
          _TimelineRow(item: items[i], isLast: i == items.length - 1),
      ],
    );

    return switch (padding) {
      final padding? => Padding(padding: padding, child: content),
      null => content,
    };
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.item, required this.isLast});

  final KitTimelineItem item;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final colors = context.colors;
    final spacing = context.spacing;
    final textTheme = context.textTheme;

    final lineColor = item.status == KitTimelineStatus.completed
        ? colors.success
        : colorScheme.outlineVariant;

    final titleStyle = item.status == KitTimelineStatus.active
        ? textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)
        : textTheme.titleSmall;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: spacing.lg,
            child: Column(
              children: [
                _TimelineNode(item: item),
                if (!isLast)
                  Expanded(
                    child: Center(
                      child: SizedBox(
                        width: spacing.xs / 2,
                        height: double.infinity,
                        child: DecoratedBox(
                          decoration: BoxDecoration(color: lineColor),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(width: spacing.md),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : spacing.md),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: spacing.xs,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: spacing.sm,
                    runSpacing: spacing.xs,
                    children: [
                      Text(item.title, style: titleStyle),
                      if (item.timestamp case final timestamp?)
                        Text(
                          timestamp,
                          style: textTheme.labelSmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                  if (item.subtitle case final subtitle?)
                    Text(
                      subtitle,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ?item.content,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineNode extends StatelessWidget {
  const _TimelineNode({required this.item});

  final KitTimelineItem item;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final colors = context.colors;
    final spacing = context.spacing;
    final borderWidth = spacing.xs / 2;

    if (item.leading case final leading?) {
      final (containerColor, foregroundColor) = switch (item.status) {
        KitTimelineStatus.completed => (
          colors.successContainer,
          colors.onSuccessContainer,
        ),
        KitTimelineStatus.active => (
          colorScheme.primaryContainer,
          colorScheme.onPrimaryContainer,
        ),
        KitTimelineStatus.upcoming => (
          colorScheme.surfaceContainerHighest,
          colorScheme.onSurfaceVariant,
        ),
        KitTimelineStatus.error => (
          colorScheme.errorContainer,
          colorScheme.onErrorContainer,
        ),
      };
      return SizedBox.square(
        dimension: spacing.lg,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: containerColor,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: IconTheme.merge(
              data: IconThemeData(size: spacing.md, color: foregroundColor),
              child: leading,
            ),
          ),
        ),
      );
    }

    return switch (item.status) {
      KitTimelineStatus.completed => SizedBox.square(
        dimension: spacing.lg,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.success,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.check, size: spacing.md, color: colors.onSuccess),
        ),
      ),
      KitTimelineStatus.active => SizedBox.square(
        dimension: spacing.lg,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            shape: BoxShape.circle,
            border: Border.all(color: colorScheme.primary, width: borderWidth),
          ),
          child: Center(
            child: SizedBox.square(
              dimension: spacing.sm,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
      ),
      KitTimelineStatus.upcoming => SizedBox.square(
        dimension: spacing.lg,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.surface,
            shape: BoxShape.circle,
            border: Border.all(
              color: colorScheme.outlineVariant,
              width: borderWidth,
            ),
          ),
        ),
      ),
      KitTimelineStatus.error => SizedBox.square(
        dimension: spacing.lg,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.error,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.close,
            size: spacing.md,
            color: colorScheme.onError,
          ),
        ),
      ),
    };
  }
}
