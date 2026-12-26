import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_bottom_sheet.dart';

@KitPreview(group: 'KitBottomSheet', name: 'có tiêu đề')
Widget kitBottomSheetWithTitle() {
  return Builder(
    builder: (context) => KitBottomSheet(
      title: 'Chọn phương thức',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: const [
          Text('Chuyển khoản ngân hàng'),
          Text('Thanh toán khi nhận hàng'),
        ],
      ),
    ),
  );
}

@KitPreview(group: 'KitBottomSheet', name: 'không tiêu đề')
Widget kitBottomSheetWithoutTitle() {
  return const KitBottomSheet(
    child: Text('Nội dung ngắn gọn không có tiêu đề.'),
  );
}

@KitPreview(group: 'KitBottomSheet', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitBottomSheetLargeText() {
  return const KitBottomSheet(
    title: 'Xác nhận thao tác',
    child: Text('Kiểm tra bố cục khi cỡ chữ phóng to gấp đôi.'),
  );
}
