import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử các trạng thái của [KitPasswordField].
class KitPasswordFieldPage extends StatefulWidget {
  const KitPasswordFieldPage({super.key});

  @override
  State<KitPasswordFieldPage> createState() => _KitPasswordFieldPageState();
}

class _KitPasswordFieldPageState extends State<KitPasswordFieldPage> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  bool _validated = false;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    final isValid = _formKey.currentState?.validate() ?? false;
    setState(() => _validated = isValid);
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitPasswordField',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text(
            'Bật tắt hiện mật khẩu và kiểm tra',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: spacing.sm,
              children: [
                KitPasswordField(
                  controller: _passwordController,
                  label: 'Mật khẩu',
                  hint: 'Nhập ít nhất 8 ký tự',
                  showPasswordLabel: 'Hiện mật khẩu',
                  hidePasswordLabel: 'Ẩn mật khẩu',
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    if ((value ?? '').length < 8) {
                      return 'Mật khẩu cần ít nhất 8 ký tự.';
                    }
                    return null;
                  },
                  onSubmitted: (_) => _submit(),
                ),
                KitButton(label: 'Kiểm tra mật khẩu', onPressed: _submit),
                if (_validated) const Text('Mật khẩu hợp lệ.'),
              ],
            ),
          ),
          SizedBox(height: spacing.lg),
          Text('Các trạng thái khác', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          const KitPasswordField(
            initialValue: '1234',
            label: 'Trạng thái lỗi',
            errorText: 'Mật khẩu không khớp.',
            showPasswordLabel: 'Hiện mật khẩu',
            hidePasswordLabel: 'Ẩn mật khẩu',
          ),
          SizedBox(height: spacing.md),
          const KitPasswordField(
            initialValue: 'matkhau123',
            label: 'Vô hiệu',
            enabled: false,
            showPasswordLabel: 'Hiện mật khẩu',
            hidePasswordLabel: 'Ẩn mật khẩu',
          ),
        ],
      ),
    );
  }
}
