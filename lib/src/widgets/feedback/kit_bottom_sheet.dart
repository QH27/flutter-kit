import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Khung nội dung của bottom sheet theo khoảng cách và kiểu chữ của theme.
class KitBottomSheet extends StatelessWidget {
  const KitBottomSheet({super.key, this.title, required this.child});

  /// Tiêu đề tuỳ chọn ở đầu sheet.
  final String? title;

  /// Nội dung chính, tự cuộn khi vượt quá chiều cao khả dụng.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(context.spacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.md,
        children: [
          if (title case final title?)
            Text(title, style: context.textTheme.titleLarge),
          child,
        ],
      ),
    );
  }
}

/// Mở modal bottom sheet theo bo góc của theme và tự đẩy lên khi mở bàn phím.
Future<T?> showKitBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  String? title,
  bool isDismissible = true,
  bool enableDrag = true,
  bool showDragHandle = true,
  bool isScrollControlled = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: isScrollControlled,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    showDragHandle: showDragHandle,
    useSafeArea: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(context.radii.xl),
      ),
    ),
    builder: (sheetContext) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
        ),
        child: SafeArea(
          top: false,
          child: KitBottomSheet(title: title, child: builder(sheetContext)),
        ),
      );
    },
  );
}
