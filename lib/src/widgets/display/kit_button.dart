import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Các biến thể hiển thị của [KitButton].
enum KitButtonVariant { primary, secondary, outlined, text }

/// Nút bấm dùng chung theo Material 3, hỗ trợ biểu tượng và trạng thái đang tải.
class KitButton extends StatelessWidget {
  const KitButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = KitButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.isExpanded = false,
    this.loadingSemanticsLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final KitButtonVariant variant;
  final IconData? icon;
  final bool isLoading;
  final bool isExpanded;
  final String? loadingSemanticsLabel;

  @override
  Widget build(BuildContext context) {
    final content = switch (icon) {
      final icon? => Row(
        mainAxisSize: MainAxisSize.min,
        spacing: context.spacing.sm,
        children: [
          Icon(icon),
          Flexible(child: Text(label, textAlign: TextAlign.center)),
        ],
      ),
      null => Text(label, textAlign: TextAlign.center),
    };

    final child = Stack(
      alignment: Alignment.center,
      children: [
        Opacity(
          opacity: isLoading ? 0 : 1,
          child: ExcludeSemantics(excluding: isLoading, child: content),
        ),
        if (isLoading)
          SizedBox.square(
            dimension: context.spacing.md,
            child: CircularProgressIndicator(
              strokeWidth: context.spacing.xs / 2,
            ),
          ),
      ],
    );

    final effectiveOnPressed = isLoading ? null : onPressed;
    final button = switch (variant) {
      KitButtonVariant.primary => FilledButton(
        onPressed: effectiveOnPressed,
        child: child,
      ),
      KitButtonVariant.secondary => FilledButton.tonal(
        onPressed: effectiveOnPressed,
        child: child,
      ),
      KitButtonVariant.outlined => OutlinedButton(
        onPressed: effectiveOnPressed,
        child: child,
      ),
      KitButtonVariant.text => TextButton(
        onPressed: effectiveOnPressed,
        child: child,
      ),
    };

    final sizedButton = isExpanded
        ? SizedBox(width: double.infinity, child: button)
        : button;

    if (!isLoading) return sizedButton;

    return Semantics(
      label: loadingSemanticsLabel,
      liveRegion: true,
      child: sizedButton,
    );
  }
}
