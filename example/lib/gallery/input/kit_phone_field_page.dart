import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử các trạng thái của [KitPhoneField].
class KitPhoneFieldPage extends StatefulWidget {
  const KitPhoneFieldPage({super.key});

  @override
  State<KitPhoneFieldPage> createState() => _KitPhoneFieldPageState();
}

class _KitPhoneFieldPageState extends State<KitPhoneFieldPage> {
  final _formKey = GlobalKey<FormState>();
  String _currentPhone = '';
  String _submittedPhone = '';

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _submittedPhone = _currentPhone);
    }
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitPhoneField',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text(
            'Biểu mẫu kiểm tra số điện thoại',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: spacing.sm,
              children: [
                KitPhoneField(
                  label: 'Số điện thoại',
                  hint: '0912 345 678',
                  helperText: 'Hỗ trợ dán +84 912 345 678 hoặc 84912345678.',
                  invalidPhoneMessage: 'Số điện thoại Việt Nam chưa hợp lệ.',
                  showClearButton: true,
                  clearSemanticsLabel: 'Xoá số điện thoại',
                  textInputAction: TextInputAction.done,
                  validator: (phone) => (phone == null || phone.isEmpty)
                      ? 'Vui lòng nhập số điện thoại.'
                      : null,
                  onChanged: (phone) => _currentPhone = phone,
                  onSubmitted: (_) => _submit(),
                ),
                KitButton(label: 'Kiểm tra số điện thoại', onPressed: _submit),
                if (_submittedPhone.isNotEmpty)
                  Text('Đã chuẩn hoá: $_submittedPhone'),
              ],
            ),
          ),
          SizedBox(height: spacing.lg),
          Text('Các trạng thái khác', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          const KitPhoneField(
            initialValue: '+84 912 345 678',
            label: 'Giá trị ban đầu',
            showClearButton: true,
            clearSemanticsLabel: 'Xoá số điện thoại',
          ),
          SizedBox(height: spacing.md),
          const KitPhoneField(
            initialValue: '0123456789',
            label: 'Trạng thái lỗi',
            errorText: 'Đầu số không phải di động Việt Nam hợp lệ.',
          ),
          SizedBox(height: spacing.md),
          const KitPhoneField(
            initialValue: '0987654321',
            label: 'Chỉ đọc',
            readOnly: true,
            showClearButton: true,
            clearSemanticsLabel: 'Xoá số điện thoại',
          ),
          SizedBox(height: spacing.md),
          const KitPhoneField(
            initialValue: '0901234567',
            label: 'Vô hiệu',
            enabled: false,
            showClearButton: true,
            clearSemanticsLabel: 'Xoá số điện thoại',
          ),
        ],
      ),
    );
  }
}
