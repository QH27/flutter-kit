import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử các trạng thái của [KitTextField].
class KitTextFieldPage extends StatefulWidget {
  const KitTextFieldPage({super.key});

  @override
  State<KitTextFieldPage> createState() => _KitTextFieldPageState();
}

class _KitTextFieldPageState extends State<KitTextFieldPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _searchController = TextEditingController(text: 'Từ khoá mẫu');
  String _submittedEmail = '';

  @override
  void dispose() {
    _emailController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _submittedEmail = _emailController.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitTextField',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text(
            'Biểu mẫu kiểm tra hợp lệ',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: spacing.sm,
              children: [
                KitTextField(
                  controller: _emailController,
                  label: 'Email',
                  hint: 'ten@congty.vn',
                  helperText: 'Nhập email hợp lệ để thử kiểm tra Form.',
                  prefixIcon: const Icon(Icons.email_outlined),
                  showClearButton: true,
                  clearSemanticsLabel: 'Xoá email',
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) {
                      return 'Vui lòng nhập email.';
                    }
                    if (!trimmed.contains('@')) {
                      return 'Email cần có ký tự @.';
                    }
                    return null;
                  },
                  onSubmitted: (_) => _submit(),
                ),
                KitButton(label: 'Kiểm tra biểu mẫu', onPressed: _submit),
                if (_submittedEmail.isNotEmpty)
                  Text('Đã xác nhận: $_submittedEmail'),
              ],
            ),
          ),
          SizedBox(height: spacing.lg),
          Text('Nút xoá nhanh', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitTextField(
            controller: _searchController,
            label: 'Tìm kiếm',
            prefixIcon: const Icon(Icons.search),
            showClearButton: true,
            clearSemanticsLabel: 'Xoá từ khoá',
          ),
          SizedBox(height: spacing.lg),
          Text('Các trạng thái khác', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          const KitTextField(
            initialValue: 'sai-dinh-dang',
            label: 'Trạng thái lỗi',
            errorText: 'Giá trị nhập vào chưa hợp lệ.',
          ),
          SizedBox(height: spacing.md),
          const KitTextField(
            initialValue: 'Chỉ đọc, không thể sửa',
            label: 'Chỉ đọc',
            readOnly: true,
            showClearButton: true,
            clearSemanticsLabel: 'Xoá nội dung',
          ),
          SizedBox(height: spacing.md),
          const KitTextField(
            initialValue: 'Đang bị vô hiệu',
            label: 'Vô hiệu',
            enabled: false,
            showClearButton: true,
            clearSemanticsLabel: 'Xoá nội dung',
          ),
        ],
      ),
    );
  }
}
