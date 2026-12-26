import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Thanh thông báo mất kết nối mạng có thể thu gọn mượt mà và nút hành động.
class KitOfflineBanner extends StatelessWidget {
  const KitOfflineBanner({
    super.key,
    required this.isOffline,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.icon = Icons.wifi_off,
  }) : assert(
         (actionLabel == null) == (onAction == null),
         'actionLabel và onAction phải truyền cùng nhau.',
       );

  final bool isOffline;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final spacing = context.spacing;
    final duration = context.durations.fast;
    final child = isOffline
        ? Semantics(
            liveRegion: true,
            child: Material(
              color: colorScheme.errorContainer,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: spacing.md,
                  vertical: spacing.sm,
                ),
                child: Row(
                  spacing: spacing.sm,
                  children: [
                    Icon(icon, color: colorScheme.onErrorContainer),
                    Expanded(
                      child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: spacing.sm,
                        runSpacing: spacing.xs,
                        children: [
                          Text(
                            message,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onErrorContainer,
                            ),
                          ),
                          if (actionLabel case final actionLabel?)
                            TextButton(
                              onPressed: onAction,
                              style: TextButton.styleFrom(
                                foregroundColor: colorScheme.onErrorContainer,
                              ),
                              child: Text(actionLabel),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        : const SizedBox.shrink();

    if (duration == Duration.zero) return child;

    return AnimatedSize(
      duration: duration,
      curve: Curves.easeOut,
      alignment: Alignment.topCenter,
      child: child,
    );
  }
}
