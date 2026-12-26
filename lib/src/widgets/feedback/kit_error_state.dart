import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';
import '../display/kit_button.dart';

/// Màn hình hoặc khung báo lỗi kèm nút thử lại và trạng thái đang tải.
class KitErrorState extends StatelessWidget {
  const KitErrorState({
    super.key,
    required this.title,
    this.description,
    required this.retryLabel,
    required this.onRetry,
    this.isRetrying = false,
    this.icon = Icons.error_outline,
  });

  final String title;
  final String? description;
  final String retryLabel;
  final VoidCallback? onRetry;
  final bool isRetrying;
  final IconData icon;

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
                color: colorScheme.errorContainer,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: EdgeInsets.all(spacing.md),
                child: Icon(
                  icon,
                  size: spacing.xl,
                  color: colorScheme.onErrorContainer,
                ),
              ),
            ),
            Text(
              title,
              style: context.textTheme.titleMedium?.copyWith(
                color: colorScheme.error,
              ),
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
            Padding(
              padding: EdgeInsets.only(top: spacing.sm),
              child: KitButton(
                label: retryLabel,
                onPressed: onRetry,
                isLoading: isRetrying,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
