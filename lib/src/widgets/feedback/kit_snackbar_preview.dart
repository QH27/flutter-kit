import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_snackbar.dart';

@KitPreview(group: 'KitSnackbar', name: 'info')
Widget kitSnackBarInfo() => const _SnackBarPreviewBox(
  type: KitSnackBarType.info,
  message: 'Đã sao chép liên kết.',
);

@KitPreview(group: 'KitSnackbar', name: 'success')
Widget kitSnackBarSuccess() => const _SnackBarPreviewBox(
  type: KitSnackBarType.success,
  message: 'Lưu dữ liệu thành công.',
);

@KitPreview(group: 'KitSnackbar', name: 'error')
Widget kitSnackBarError() => const _SnackBarPreviewBox(
  type: KitSnackBarType.error,
  message: 'Không thể kết nối máy chủ.',
);

@KitPreview(group: 'KitSnackbar', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitSnackBarLargeText() => const _SnackBarPreviewBox(
  type: KitSnackBarType.success,
  message: 'Kiểm tra chữ phóng to.',
);

class _SnackBarPreviewBox extends StatelessWidget {
  const _SnackBarPreviewBox({required this.type, required this.message});

  final KitSnackBarType type;
  final String message;

  @override
  Widget build(BuildContext context) {
    final background = switch (type) {
      KitSnackBarType.info => context.colorScheme.inverseSurface,
      KitSnackBarType.success => context.colors.successContainer,
      KitSnackBarType.error => context.colorScheme.errorContainer,
    };
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(context.radii.md),
      child: Padding(
        padding: EdgeInsets.all(context.spacing.md),
        child: KitSnackBarContent(message: message, type: type),
      ),
    );
  }
}
