import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử [KitBottomSheet] và [showKitBottomSheet].
class KitBottomSheetPage extends StatefulWidget {
  const KitBottomSheetPage({super.key});

  @override
  State<KitBottomSheetPage> createState() => _KitBottomSheetPageState();
}

class _KitBottomSheetPageState extends State<KitBottomSheetPage> {
  String? _lastResult;

  Future<void> _openStandardSheet() async {
    final result = await showKitBottomSheet<String>(
      context: context,
      title: 'Chọn phương thức',
      builder: (sheetContext) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ListTile(
              title: const Text('Chuyển khoản ngân hàng'),
              onTap: () => Navigator.of(sheetContext).pop('Chuyển khoản'),
            ),
            ListTile(
              title: const Text('Thanh toán khi nhận hàng'),
              onTap: () => Navigator.of(sheetContext).pop('Tiền mặt'),
            ),
          ],
        );
      },
    );
    if (!mounted || result == null) return;
    setState(() => _lastResult = result);
  }

  Future<void> _openFormSheet() async {
    final controller = TextEditingController();
    final result = await showKitBottomSheet<String>(
      context: context,
      title: 'Ghi chú đơn hàng',
      builder: (sheetContext) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: sheetContext.spacing.md,
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Nhập ghi chú',
                border: OutlineInputBorder(),
              ),
            ),
            FilledButton(
              onPressed: () =>
                  Navigator.of(sheetContext).pop(controller.text.trim()),
              child: const Text('Lưu ghi chú'),
            ),
          ],
        );
      },
    );
    controller.dispose();
    if (!mounted || result == null) return;
    setState(() => _lastResult = result.isEmpty ? 'Ghi chú trống' : result);
  }

  Future<void> _openNonDismissibleSheet() async {
    await showKitBottomSheet<void>(
      context: context,
      title: 'Thao tác bắt buộc',
      isDismissible: false,
      enableDrag: false,
      showDragHandle: false,
      builder: (sheetContext) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: sheetContext.spacing.md,
          children: [
            const Text('Không thể chạm nền ngoài hoặc kéo để đóng.'),
            FilledButton(
              onPressed: () => Navigator.of(sheetContext).pop(),
              child: const Text('Đã hiểu'),
            ),
          ],
        );
      },
    );
    if (!mounted) return;
    setState(() => _lastResult = 'Đã đóng sheet bắt buộc');
  }

  @override
  Widget build(BuildContext context) {
    return GalleryScaffold(
      title: 'KitBottomSheet',
      body: ListView(
        padding: EdgeInsets.all(context.spacing.md),
        children: [
          Wrap(
            spacing: context.spacing.sm,
            runSpacing: context.spacing.sm,
            children: [
              FilledButton(
                onPressed: _openStandardSheet,
                child: const Text('Mở sheet chuẩn'),
              ),
              FilledButton.tonal(
                onPressed: _openFormSheet,
                child: const Text('Mở sheet có ô nhập'),
              ),
              OutlinedButton(
                onPressed: _openNonDismissibleSheet,
                child: const Text('Mở sheet không tự đóng'),
              ),
            ],
          ),
          if (_lastResult case final result?) ...[
            SizedBox(height: context.spacing.md),
            Text('Kết quả gần nhất: $result'),
          ],
        ],
      ),
    );
  }
}
