import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử [KitSnackBarContent] và [showKitSnackBar].
class KitSnackbarPage extends StatefulWidget {
  const KitSnackbarPage({super.key});

  @override
  State<KitSnackbarPage> createState() => _KitSnackbarPageState();
}

class _KitSnackbarPageState extends State<KitSnackbarPage> {
  int _actionCount = 0;

  @override
  Widget build(BuildContext context) {
    return GalleryScaffold(
      title: 'KitSnackbar',
      body: ListView(
        padding: EdgeInsets.all(context.spacing.md),
        children: [
          Wrap(
            spacing: context.spacing.sm,
            runSpacing: context.spacing.sm,
            children: [
              FilledButton(
                onPressed: () => showKitSnackBar(
                  context: context,
                  message: 'Đã sao chép liên kết.',
                ),
                child: const Text('Info'),
              ),
              FilledButton.tonal(
                onPressed: () => showKitSnackBar(
                  context: context,
                  message: 'Lưu dữ liệu thành công.',
                  type: KitSnackBarType.success,
                ),
                child: const Text('Success'),
              ),
              OutlinedButton(
                onPressed: () => showKitSnackBar(
                  context: context,
                  message: 'Không thể kết nối máy chủ.',
                  type: KitSnackBarType.error,
                ),
                child: const Text('Error'),
              ),
              FilledButton(
                onPressed: () => showKitSnackBar(
                  context: context,
                  message: 'Đã lưu nháp bài viết.',
                  type: KitSnackBarType.info,
                  actionLabel: 'Hoàn tác',
                  onAction: () => setState(() => _actionCount++),
                ),
                child: const Text('With Action'),
              ),
            ],
          ),
          SizedBox(height: context.spacing.md),
          Text('Số lần bấm nút hành động: $_actionCount'),
        ],
      ),
    );
  }
}
