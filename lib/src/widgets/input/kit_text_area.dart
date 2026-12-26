import 'package:material_ui/material_ui.dart';

import 'kit_text_field.dart';

/// Ô nhập văn bản nhiều dòng dựa trên [KitTextField], hỗ trợ đếm ký tự tối đa.
class KitTextArea extends StatelessWidget {
  const KitTextArea({
    super.key,
    this.controller,
    this.initialValue,
    this.focusNode,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.minLines = 3,
    this.maxLines = 6,
    this.maxLength,
    this.enabled = true,
    this.readOnly = false,
    this.validator,
    this.autovalidateMode,
    this.onChanged,
  }) : assert(
         controller == null || initialValue == null,
         'Không truyền đồng thời controller và initialValue.',
       ),
       assert(
         minLines >= 1 && maxLines >= minLines,
         'maxLines phải lớn hơn hoặc bằng minLines.',
       );

  final TextEditingController? controller;
  final String? initialValue;
  final FocusNode? focusNode;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final int minLines;
  final int maxLines;
  final int? maxLength;
  final bool enabled;
  final bool readOnly;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode? autovalidateMode;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return KitTextField(
      controller: controller,
      initialValue: initialValue,
      focusNode: focusNode,
      label: label,
      hint: hint,
      helperText: helperText,
      errorText: errorText,
      minLines: minLines,
      maxLines: maxLines,
      maxLength: maxLength,
      enabled: enabled,
      readOnly: readOnly,
      keyboardType: TextInputType.multiline,
      textInputAction: TextInputAction.newline,
      validator: validator,
      autovalidateMode: autovalidateMode,
      onChanged: onChanged,
    );
  }
}
