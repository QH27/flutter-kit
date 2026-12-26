import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử các trạng thái của [KitTextArea].
class KitTextAreaPage extends StatefulWidget {
  const KitTextAreaPage({super.key});

  @override
  State<KitTextAreaPage> createState() => _KitTextAreaPageState();
}

class _KitTextAreaPageState extends State<KitTextAreaPage> {
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitTextArea',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Đếm ký tự tối đa', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitTextArea(
            controller: _noteController,
            label: 'Mô tả công việc',
            hint: 'Nhập ghi chú nhiều dòng...',
            helperText: 'Tối đa 200 ký tự.',
            maxLength: 200,
          ),
          SizedBox(height: spacing.lg),
          Text('Các trạng thái khác', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          const KitTextArea(
            initialValue: 'Chưa đủ thông tin',
            label: 'Trạng thái lỗi',
            errorText: 'Nội dung cần ít nhất 30 ký tự.',
          ),
          SizedBox(height: spacing.md),
          const KitTextArea(
            initialValue: 'Nội dung chỉ đọc nhiều dòng.\nDòng thứ hai.',
            label: 'Chỉ đọc',
            readOnly: true,
          ),
          SizedBox(height: spacing.md),
          const KitTextArea(
            initialValue: 'Ô nhập đã bị vô hiệu hoá.',
            label: 'Vô hiệu',
            enabled: false,
          ),
        ],
      ),
    );
  }
}
