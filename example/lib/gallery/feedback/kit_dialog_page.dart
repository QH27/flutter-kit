import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử [KitDialog], [showKitAlertDialog] và [showKitConfirmDialog].
class KitDialogPage extends StatefulWidget {
  const KitDialogPage({super.key});

  @override
  State<KitDialogPage> createState() => _KitDialogPageState();
}

class _KitDialogPageState extends State<KitDialogPage> {
  String? _lastResult;

  Future<void> _openAlert() async {
    await showKitAlertDialog(
      context: context,
      title: 'Thông báo',
      message: 'Dữ liệu đã được đồng bộ lên hệ thống.',
      okLabel: 'Đóng',
    );
    if (!mounted) return;
    setState(() => _lastResult = 'Đã đóng thông báo');
  }

  Future<void> _openConfirm() async {
    final confirmed = await showKitConfirmDialog(
      context: context,
      title: 'Lưu thay đổi?',
      message: 'Các chỉnh sửa hiện tại sẽ được áp dụng ngay.',
      confirmLabel: 'Lưu',
      cancelLabel: 'Huỷ',
    );
    if (!mounted) return;
    setState(() => _lastResult = 'Xác nhận: $confirmed');
  }

  Future<void> _openDestructiveConfirm() async {
    final confirmed = await showKitConfirmDialog(
      context: context,
      title: 'Xoá tài khoản?',
      message: 'Toàn bộ dữ liệu liên quan sẽ bị xoá vĩnh viễn.',
      confirmLabel: 'Xoá',
      cancelLabel: 'Huỷ',
      isDestructive: true,
    );
    if (!mounted) return;
    setState(() => _lastResult = 'Xoá: $confirmed');
  }

  @override
  Widget build(BuildContext context) {
    return GalleryScaffold(
      title: 'KitDialog',
      body: ListView(
        padding: EdgeInsets.all(context.spacing.md),
        children: [
          Wrap(
            spacing: context.spacing.sm,
            runSpacing: context.spacing.sm,
            children: [
              FilledButton(
                onPressed: _openAlert,
                child: const Text('Mở thông báo'),
              ),
              FilledButton.tonal(
                onPressed: _openConfirm,
                child: const Text('Mở xác nhận'),
              ),
              OutlinedButton(
                onPressed: _openDestructiveConfirm,
                child: const Text('Mở xác nhận xoá'),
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
