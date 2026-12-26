import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Các biến thể hiển thị của [KitCard].
enum KitCardVariant { elevated, filled, outlined }

/// Thẻ chứa nội dung theo Material 3 với 3 biến thể và hỗ trợ tương tác chạm.
class KitCard extends StatelessWidget {
  const KitCard({
    super.key,
    required this.child,
    this.variant = KitCardVariant.elevated,
    this.padding,
    this.margin = EdgeInsets.zero,
    this.onTap,
    this.onLongPress,
    this.enabled = true,
    this.borderRadius,
    this.backgroundColor,
    this.borderColor,
    this.semanticsLabel,
  });

  /// Nội dung hiển thị bên trong thẻ.
  final Widget child;

  /// Biến thể bề mặt của thẻ.
  final KitCardVariant variant;

  /// Khoảng đệm bên trong thẻ, mặc định dùng `context.spacing.md`.
  final EdgeInsetsGeometry? padding;

  /// Khoảng lề bên ngoài thẻ.
  final EdgeInsetsGeometry margin;

  /// Callback khi người dùng chạm vào thẻ.
  final VoidCallback? onTap;

  /// Callback khi người dùng nhấn giữ thẻ.
  final VoidCallback? onLongPress;

  /// Cho phép tương tác hay đang bị vô hiệu hóa.
  final bool enabled;

  /// Bán kính bo góc, mặc định dùng `context.radii.md`.
  final double? borderRadius;

  /// Màu nền tùy chỉnh cho thẻ.
  final Color? backgroundColor;

  /// Màu viền tùy chỉnh (ưu tiên cho biến thể [KitCardVariant.outlined]).
  final Color? borderColor;

  /// Nhãn ngữ nghĩa cho trình đọc màn hình.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final resolvedRadius = borderRadius ?? context.radii.md;
    final shapeBorderRadius = BorderRadius.circular(resolvedRadius);
    final side = variant == KitCardVariant.outlined || borderColor != null
        ? BorderSide(color: borderColor ?? context.colorScheme.outlineVariant)
        : BorderSide.none;
    final shape = RoundedRectangleBorder(
      borderRadius: shapeBorderRadius,
      side: side,
    );

    Widget content = Padding(
      padding: padding ?? EdgeInsets.all(context.spacing.md),
      child: child,
    );

    if (onTap != null || onLongPress != null) {
      content = InkWell(
        onTap: enabled ? onTap : null,
        onLongPress: enabled ? onLongPress : null,
        borderRadius: shapeBorderRadius,
        child: content,
      );
    }

    if (!enabled) {
      content = Opacity(
        opacity: Theme.of(context).disabledColor.a,
        child: content,
      );
    }

    final card = switch (variant) {
      KitCardVariant.elevated => Card(
        color: backgroundColor,
        margin: margin,
        clipBehavior: Clip.antiAlias,
        shape: shape,
        child: content,
      ),
      KitCardVariant.filled => Card.filled(
        color: backgroundColor,
        margin: margin,
        clipBehavior: Clip.antiAlias,
        shape: shape,
        child: content,
      ),
      KitCardVariant.outlined => Card.outlined(
        color: backgroundColor,
        margin: margin,
        clipBehavior: Clip.antiAlias,
        shape: shape,
        child: content,
      ),
    };

    return Semantics(
      label: semanticsLabel,
      enabled: enabled,
      button: onTap != null,
      child: card,
    );
  }
}
