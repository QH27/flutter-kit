import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_otp_field.dart';

@KitPreview(group: 'KitOtpField', name: 'mặc định')
Widget kitOtpFieldDefault() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitOtpField(semanticsLabel: 'Mã xác thực OTP 6 số'),
  ),
);

@KitPreview(group: 'KitOtpField', name: 'đang nhập và focus')
Widget kitOtpFieldFocused() => const _OtpPreviewHost(
  initialText: '123',
  autofocus: true,
  semanticsLabel: 'Mã xác thực OTP 6 số',
);

@KitPreview(group: 'KitOtpField', name: 'ẩn ký tự')
Widget kitOtpFieldObscured() => const _OtpPreviewHost(
  initialText: '1234',
  obscureText: true,
  semanticsLabel: 'Mã PIN 6 số',
);

@KitPreview(group: 'KitOtpField', name: 'lỗi')
Widget kitOtpFieldError() => const _OtpPreviewHost(
  initialText: '123456',
  errorText: 'Mã OTP chưa đúng hoặc đã hết hạn.',
  semanticsLabel: 'Mã xác thực OTP 6 số',
);

@KitPreview(group: 'KitOtpField', name: 'vô hiệu')
Widget kitOtpFieldDisabled() => const _OtpPreviewHost(
  initialText: '45',
  enabled: false,
  semanticsLabel: 'Mã xác thực OTP bị vô hiệu',
);

@KitPreview(group: 'KitOtpField', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitOtpFieldLargeText() => const _OtpPreviewHost(
  initialText: '123456',
  errorText: 'Kiểm tra hiển thị khi chữ phóng to.',
  semanticsLabel: 'Mã xác thực OTP 6 số',
);

class _OtpPreviewHost extends StatefulWidget {
  const _OtpPreviewHost({
    required this.initialText,
    required this.semanticsLabel,
    this.autofocus = false,
    this.obscureText = false,
    this.errorText,
    this.enabled = true,
  });

  final String initialText;
  final String semanticsLabel;
  final bool autofocus;
  final bool obscureText;
  final String? errorText;
  final bool enabled;

  @override
  State<_OtpPreviewHost> createState() => _OtpPreviewHostState();
}

class _OtpPreviewHostState extends State<_OtpPreviewHost> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialText,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(context.spacing.md),
      child: KitOtpField(
        controller: _controller,
        autofocus: widget.autofocus,
        obscureText: widget.obscureText,
        errorText: widget.errorText,
        enabled: widget.enabled,
        semanticsLabel: widget.semanticsLabel,
      ),
    );
  }
}
