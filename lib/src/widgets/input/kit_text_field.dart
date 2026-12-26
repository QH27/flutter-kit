import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Ô nhập chữ theo Material 3, hỗ trợ nút xoá nhanh và kiểm tra hợp lệ trong [Form].
class KitTextField extends StatefulWidget {
  const KitTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.focusNode,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.showClearButton = false,
    this.clearSemanticsLabel,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.minLines,
    this.maxLines = 1,
    this.maxLength,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.autofillHints,
    this.validator,
    this.autovalidateMode,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
  }) : assert(
         controller == null || initialValue == null,
         'Không truyền đồng thời controller và initialValue.',
       ),
       assert(
         !showClearButton || clearSemanticsLabel != null,
         'Khi showClearButton là true cần truyền clearSemanticsLabel.',
       );

  final TextEditingController? controller;
  final String? initialValue;
  final FocusNode? focusNode;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool showClearButton;
  final String? clearSemanticsLabel;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final bool autofocus;
  final int? minLines;
  final int? maxLines;
  final int? maxLength;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode? autovalidateMode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final GestureTapCallback? onTap;

  @override
  State<KitTextField> createState() => _KitTextFieldState();
}

class _KitTextFieldState extends State<KitTextField> {
  TextEditingController? _internalController;

  TextEditingController? get _effectiveController =>
      widget.controller ?? _internalController;

  @override
  void initState() {
    super.initState();
    if (widget.showClearButton && widget.controller == null) {
      _internalController = TextEditingController(text: widget.initialValue);
    }
  }

  @override
  void didUpdateWidget(KitTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      } else if (widget.showClearButton) {
        _internalController = TextEditingController(text: widget.initialValue);
      }
    } else if (widget.showClearButton &&
        widget.controller == null &&
        _internalController == null) {
      _internalController = TextEditingController(text: widget.initialValue);
    } else if (!widget.showClearButton && _internalController != null) {
      _internalController?.dispose();
      _internalController = null;
    }
  }

  @override
  void dispose() {
    _internalController?.dispose();
    super.dispose();
  }

  Widget? _buildSuffix(TextEditingController? controller) {
    if (!widget.showClearButton ||
        !widget.enabled ||
        widget.readOnly ||
        controller == null) {
      return widget.suffixIcon;
    }

    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, child) {
        if (value.text.isEmpty) {
          return child ?? const SizedBox.shrink();
        }
        final clearButton = IconButton(
          icon: const Icon(Icons.close),
          tooltip: widget.clearSemanticsLabel,
          onPressed: () {
            controller.clear();
            widget.onChanged?.call('');
          },
        );
        if (child case final suffix?) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [clearButton, suffix],
          );
        }
        return clearButton;
      },
      child: widget.suffixIcon,
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = _effectiveController;
    final resolvedSuffix = _buildSuffix(controller);
    final spacing = context.spacing;

    return TextFormField(
      controller: controller,
      initialValue: controller == null ? widget.initialValue : null,
      focusNode: widget.focusNode,
      obscureText: widget.obscureText,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      autofocus: widget.autofocus,
      minLines: widget.minLines,
      maxLines: widget.maxLines,
      maxLength: widget.maxLength,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      textCapitalization: widget.textCapitalization,
      inputFormatters: widget.inputFormatters,
      autofillHints: widget.autofillHints,
      validator: widget.validator,
      autovalidateMode: widget.autovalidateMode,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onSubmitted,
      onTap: widget.onTap,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.radii.md),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: spacing.md,
          vertical: spacing.md,
        ),
        labelText: widget.label,
        hintText: widget.hint,
        helperText: widget.helperText,
        errorText: widget.errorText,
        helperMaxLines: 2,
        errorMaxLines: 2,
        prefixIcon: widget.prefixIcon,
        suffixIcon: resolvedSuffix,
      ),
    );
  }
}
