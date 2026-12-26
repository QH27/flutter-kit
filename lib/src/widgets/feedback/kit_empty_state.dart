import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';
import '../display/kit_button.dart';

/// Màn hình hoặc khung thông báo trạng thái rỗng kèm nút hành động tùy chọn.
class KitEmptyState extends StatelessWidget {
  const KitEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.description,
    this.actionLabel,
    this.onAction,
  }) : assert(
         (actionLabel == null) == (onAction == null),
         'actionLabel và onAction phải truyền cùng nhau.',
       );

  final IconData icon;
  final String title;
  final String? description;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final spacing = context.spacing;
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(spacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: spacing.sm,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: EdgeInsets.all(spacing.md),
                child: Icon(
                  icon,
                  size: spacing.xl,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            Text(
              title,
              style: context.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            if (description case final description?)
              Text(
                description,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            if (actionLabel case final actionLabel?)
              Padding(
                padding: EdgeInsets.only(top: spacing.sm),
                child: KitButton(label: actionLabel, onPressed: onAction),
              ),
          ],
        ),
      ),
    );
  }
}
