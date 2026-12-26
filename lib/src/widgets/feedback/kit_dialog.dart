import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Hộp thoại theo bo góc và bố cục cuộn an toàn của theme.
class KitDialog extends StatelessWidget {
  const KitDialog({
    super.key,
    required this.title,
    required this.message,
    required this.actions,
  });

  /// Tiêu đề của hộp thoại.
  final String title;

  /// Nội dung thông báo chính.
  final String message;

  /// Danh sách nút hành động ở cuối hộp thoại.
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(context.radii.lg),
      ),
      title: Text(title),
      content: Text(message),
      actions: actions,
    );
  }
}

/// Mở hộp thoại xác nhận, trả về `true` khi xác nhận và `false` khi huỷ hoặc đóng.
Future<bool> showKitConfirmDialog({
  required BuildContext context,
  required String title,
  required String message,
  required String confirmLabel,
  required String cancelLabel,
  bool isDestructive = false,
  bool barrierDismissible = true,
}) async {
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (dialogContext) {
      final colorScheme = dialogContext.colorScheme;
      return KitDialog(
        title: title,
        message: message,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(cancelLabel),
          ),
          FilledButton(
            style: isDestructive
                ? FilledButton.styleFrom(
                    backgroundColor: colorScheme.error,
                    foregroundColor: colorScheme.onError,
                  )
                : null,
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      );
    },
  );
  return result ?? false;
}

/// Mở hộp thoại thông báo một nút đóng.
Future<void> showKitAlertDialog({
  required BuildContext context,
  required String title,
  required String message,
  required String okLabel,
  bool barrierDismissible = true,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (dialogContext) {
      return KitDialog(
        title: title,
        message: message,
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(okLabel),
          ),
        ],
      );
    },
  );
}
