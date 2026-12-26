import 'package:material_ui/material_ui.dart';

import 'kit_text_field.dart';

/// Ô nhập mật khẩu dựa trên [KitTextField], có nút bật hoặc tắt ẩn ký tự.
class KitPasswordField extends StatefulWidget {
  const KitPasswordField({
    super.key,
    this.controller,
    this.initialValue,
    this.focusNode,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    required this.showPasswordLabel,
    required this.hidePasswordLabel,
    this.enabled = true,
    this.readOnly = false,
    this.textInputAction,
    this.autofillHints = const [AutofillHints.password],
    this.validator,
    this.autovalidateMode,
    this.onChanged,
    this.onSubmitted,
  }) : assert(
         controller == null || initialValue == null,
         'Không truyền đồng thời controller và initialValue.',
       );

  final TextEditingController? controller;
  final String? initialValue;
  final FocusNode? focusNode;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final String showPasswordLabel;
  final String hidePasswordLabel;
  final bool enabled;
  final bool readOnly;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode? autovalidateMode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<KitPasswordField> createState() => _KitPasswordFieldState();
}

class _KitPasswordFieldState extends State<KitPasswordField> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    return KitTextField(
      controller: widget.controller,
      initialValue: widget.initialValue,
      focusNode: widget.focusNode,
      label: widget.label,
      hint: widget.hint,
      helperText: widget.helperText,
      errorText: widget.errorText,
      obscureText: _obscured,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: widget.textInputAction,
      autofillHints: widget.autofillHints,
      validator: widget.validator,
      autovalidateMode: widget.autovalidateMode,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      suffixIcon: IconButton(
        icon: Icon(
          _obscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        ),
        tooltip: _obscured
            ? widget.showPasswordLabel
            : widget.hidePasswordLabel,
        onPressed: widget.enabled
            ? () => setState(() => _obscured = !_obscured)
            : null,
      ),
    );
  }
}
