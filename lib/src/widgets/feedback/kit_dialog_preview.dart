import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_dialog.dart';

@KitPreview(group: 'KitDialog', name: 'xác nhận')
Widget kitDialogConfirm() {
  return KitDialog(
    title: 'Lưu thay đổi?',
    message: 'Thông tin vừa chỉnh sửa sẽ được cập nhật.',
    actions: [
      TextButton(onPressed: () {}, child: const Text('Huỷ')),
      FilledButton(onPressed: () {}, child: const Text('Lưu')),
    ],
  );
}

@KitPreview(group: 'KitDialog', name: 'thông báo')
Widget kitDialogAlert() {
  return KitDialog(
    title: 'Hoàn tất',
    message: 'Đơn hàng đã được ghi nhận.',
    actions: [FilledButton(onPressed: () {}, child: const Text('Đóng'))],
  );
}

@KitPreview(group: 'KitDialog', name: 'nguy hiểm')
Widget kitDialogDestructive() {
  return Builder(
    builder: (context) {
      final colorScheme = context.colorScheme;
      return KitDialog(
        title: 'Xoá mục này?',
        message: 'Hành động này không thể hoàn tác.',
        actions: [
          TextButton(onPressed: () {}, child: const Text('Huỷ')),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.error,
              foregroundColor: colorScheme.onError,
            ),
            onPressed: () {},
            child: const Text('Xoá'),
          ),
        ],
      );
    },
  );
}

@KitPreview(group: 'KitDialog', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitDialogLargeText() {
  return KitDialog(
    title: 'Xác nhận',
    message: 'Kiểm tra hiển thị khi chữ phóng to.',
    actions: [
      TextButton(onPressed: () {}, child: const Text('Huỷ')),
      FilledButton(onPressed: () {}, child: const Text('Đồng ý')),
    ],
  );
}
