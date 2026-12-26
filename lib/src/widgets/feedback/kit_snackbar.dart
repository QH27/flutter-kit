import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Mức độ ngữ nghĩa của snackbar.
enum KitSnackBarType { info, success, error }

/// Nội dung bên trong snackbar gồm icon và thông báo theo màu ngữ nghĩa.
class KitSnackBarContent extends StatelessWidget {
  const KitSnackBarContent({
    super.key,
    required this.message,
    this.type = KitSnackBarType.info,
  });

  /// Nội dung hiển thị trong snackbar.
  final String message;

  /// Kiểu thông báo quyết định icon và màu chữ.
  final KitSnackBarType type;

  @override
  Widget build(BuildContext context) {
    final (_, foreground, icon) = _resolveSnackBarStyle(context, type);
    return Row(
      spacing: context.spacing.sm,
      children: [
        Icon(icon, color: foreground),
        Expanded(
          child: Text(message, style: TextStyle(color: foreground)),
        ),
      ],
    );
  }
}

/// Hiển thị snackbar nổi theo [type], tự ẩn snackbar cũ đang mở.
ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showKitSnackBar({
  required BuildContext context,
  required String message,
  KitSnackBarType type = KitSnackBarType.info,
  String? actionLabel,
  VoidCallback? onAction,
  Duration duration = const Duration(seconds: 4),
}) {
  if ((actionLabel == null) != (onAction == null)) {
    throw ArgumentError('actionLabel và onAction phải truyền cùng nhau.');
  }

  final (background, foreground, _) = _resolveSnackBarStyle(context, type);
  final SnackBarAction? action = actionLabel != null && onAction != null
      ? SnackBarAction(
          label: actionLabel,
          textColor: foreground,
          onPressed: onAction,
        )
      : null;

  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();
  return messenger.showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(context.radii.md),
      ),
      duration: duration,
      content: KitSnackBarContent(message: message, type: type),
      action: action,
    ),
  );
}

(Color, Color, IconData) _resolveSnackBarStyle(
  BuildContext context,
  KitSnackBarType type,
) {
  final scheme = context.colorScheme;
  final colors = context.colors;
  return switch (type) {
    KitSnackBarType.info => (
      scheme.inverseSurface,
      scheme.onInverseSurface,
      Icons.info_outline,
    ),
    KitSnackBarType.success => (
      colors.successContainer,
      colors.onSuccessContainer,
      Icons.check_circle_outline,
    ),
    KitSnackBarType.error => (
      scheme.errorContainer,
      scheme.onErrorContainer,
      Icons.error_outline,
    ),
  };
}
