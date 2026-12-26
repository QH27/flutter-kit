import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử các trạng thái của [KitOtpField].
class KitOtpFieldPage extends StatefulWidget {
  const KitOtpFieldPage({super.key});

  @override
  State<KitOtpFieldPage> createState() => _KitOtpFieldPageState();
}

class _KitOtpFieldPageState extends State<KitOtpFieldPage> {
  final _otpController = TextEditingController();
  final _pinController = TextEditingController(text: '1234');
  final _errorController = TextEditingController(text: '123456');
  final _disabledController = TextEditingController(text: '45');
  String _lastCompleted = '';

  @override
  void dispose() {
    _otpController.dispose();
    _pinController.dispose();
    _errorController.dispose();
    _disabledController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitOtpField',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Mã OTP 6 số', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitOtpField(
            controller: _otpController,
            semanticsLabel: 'Mã xác thực OTP 6 chữ số',
            onCompleted: (code) => setState(() => _lastCompleted = code),
          ),
          SizedBox(height: spacing.xs),
          if (_lastCompleted.isNotEmpty) Text('Đã hoàn tất: $_lastCompleted'),
          SizedBox(height: spacing.lg),
          Text('Mã PIN 4 số ẩn ký tự', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitOtpField(
            length: 4,
            controller: _pinController,
            obscureText: true,
            semanticsLabel: 'Mã PIN 4 chữ số',
          ),
          SizedBox(height: spacing.lg),
          Text('Trạng thái lỗi', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitOtpField(
            controller: _errorController,
            errorText: 'Mã OTP chưa đúng hoặc đã hết hạn.',
            semanticsLabel: 'Mã xác thực OTP lỗi',
          ),
          SizedBox(height: spacing.lg),
          Text('Vô hiệu', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitOtpField(
            controller: _disabledController,
            enabled: false,
            semanticsLabel: 'Mã xác thực OTP bị vô hiệu',
          ),
        ],
      ),
    );
  }
}
