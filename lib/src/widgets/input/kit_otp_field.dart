import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Ô nhập mã OTP gồm [length] ô chữ số, dùng một [TextField] ẩn phía sau để
/// hỗ trợ dán và tự động điền mã một lần.
class KitOtpField extends StatefulWidget {
  const KitOtpField({
    super.key,
    this.length = 6,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.onCompleted,
    this.errorText,
    this.enabled = true,
    this.autofocus = false,
    this.obscureText = false,
    required this.semanticsLabel,
  }) : assert(length >= 1, 'length phải lớn hơn hoặc bằng 1.');

  final int length;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final String? errorText;
  final bool enabled;
  final bool autofocus;
  final bool obscureText;
  final String semanticsLabel;

  @override
  State<KitOtpField> createState() => _KitOtpFieldState();
}

class _KitOtpFieldState extends State<KitOtpField> {
  TextEditingController? _internalController;
  FocusNode? _internalFocusNode;
  String _lastText = '';
  String? _lastCompleted;

  TextEditingController get _effectiveController =>
      widget.controller ?? (_internalController ??= TextEditingController());

  FocusNode get _effectiveFocusNode =>
      widget.focusNode ?? (_internalFocusNode ??= FocusNode());

  @override
  void initState() {
    super.initState();
    final controller =
        widget.controller ?? (_internalController = TextEditingController());
    final focusNode = widget.focusNode ?? (_internalFocusNode = FocusNode());
    _lastText = controller.text;
    _lastCompleted = controller.text.length == widget.length
        ? controller.text
        : null;
    controller.addListener(_handleControllerChanged);
    focusNode.addListener(_handleFocusChanged);
  }

  @override
  void didUpdateWidget(KitOtpField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      (oldWidget.controller ?? _internalController)?.removeListener(
        _handleControllerChanged,
      );
      if (widget.controller == null) {
        _internalController ??= TextEditingController();
      } else {
        _internalController?.dispose();
        _internalController = null;
      }
      final controller = _effectiveController;
      _lastText = controller.text;
      _lastCompleted = controller.text.length == widget.length
          ? controller.text
          : null;
      controller.addListener(_handleControllerChanged);
    }

    if (oldWidget.focusNode != widget.focusNode) {
      (oldWidget.focusNode ?? _internalFocusNode)?.removeListener(
        _handleFocusChanged,
      );
      if (widget.focusNode == null) {
        _internalFocusNode ??= FocusNode();
      } else {
        _internalFocusNode?.dispose();
        _internalFocusNode = null;
      }
      _effectiveFocusNode.addListener(_handleFocusChanged);
    }

    if (oldWidget.length != widget.length) {
      final text = _effectiveController.text;
      _lastCompleted = text.length == widget.length ? text : null;
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_handleControllerChanged);
    _effectiveFocusNode.removeListener(_handleFocusChanged);
    _internalController?.dispose();
    _internalFocusNode?.dispose();
    super.dispose();
  }

  void _handleControllerChanged() {
    final text = _effectiveController.text;
    if (text == _lastText) {
      return;
    }
    _lastText = text;
    if (text.length < widget.length) {
      _lastCompleted = null;
    }
    setState(() {});
  }

  void _handleFocusChanged() {
    setState(() {});
  }

  void _handleFieldChanged(String value) {
    widget.onChanged?.call(value);
    if (value.length == widget.length) {
      if (value != _lastCompleted) {
        _lastCompleted = value;
        widget.onCompleted?.call(value);
      }
    } else {
      _lastCompleted = null;
    }
  }

  void _moveCursorToEnd() {
    final controller = _effectiveController;
    final end = controller.text.length;
    if (controller.selection.baseOffset != end ||
        controller.selection.extentOffset != end) {
      controller.selection = TextSelection.collapsed(offset: end);
    }
  }

  void _focusAndMoveCursorToEnd() {
    _effectiveFocusNode.requestFocus();
    _moveCursorToEnd();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colorScheme = context.colorScheme;
    final text = _effectiveController.text;
    final errorText = widget.errorText;
    final hasError = errorText != null && errorText.isNotEmpty;
    final isFocused = _effectiveFocusNode.hasFocus && widget.enabled;
    final activeIndex = text.length < widget.length
        ? text.length
        : widget.length - 1;

    return Semantics(
      label: widget.semanticsLabel,
      textField: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.enabled ? _focusAndMoveCursorToEnd : null,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: Opacity(
                    opacity: 0,
                    child: TextField(
                      controller: _effectiveController,
                      focusNode: _effectiveFocusNode,
                      enabled: widget.enabled,
                      autofocus: widget.autofocus,
                      keyboardType: TextInputType.number,
                      autofillHints: const [AutofillHints.oneTimeCode],
                      enableInteractiveSelection: false,
                      showCursor: false,
                      obscureText: widget.obscureText,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(widget.length),
                      ],
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        counterText: '',
                        isCollapsed: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                      onTap: widget.enabled ? _moveCursorToEnd : null,
                      onChanged: _handleFieldChanged,
                    ),
                  ),
                ),
                IgnorePointer(
                  child: ExcludeSemantics(
                    child: Row(
                      spacing: spacing.sm,
                      children: [
                        for (var i = 0; i < widget.length; i++)
                          Expanded(
                            child: _OtpDigitBox(
                              character: i < text.length
                                  ? (widget.obscureText ? '•' : text[i])
                                  : '',
                              isFilled: i < text.length,
                              isActive: isFocused && i == activeIndex,
                              hasError: hasError,
                              enabled: widget.enabled,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (hasError) ...[
            SizedBox(height: spacing.xs),
            Text(
              errorText,
              style: context.textTheme.bodySmall?.copyWith(
                color: colorScheme.error,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _OtpDigitBox extends StatelessWidget {
  const _OtpDigitBox({
    required this.character,
    required this.isFilled,
    required this.isActive,
    required this.hasError,
    required this.enabled,
  });

  final String character;
  final bool isFilled;
  final bool isActive;
  final bool hasError;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final spacing = context.spacing;
    final borderColor = !enabled
        ? colorScheme.outlineVariant
        : hasError
        ? colorScheme.error
        : isActive
        ? colorScheme.primary
        : isFilled
        ? colorScheme.outline
        : colorScheme.outlineVariant;
    final fillColor = !enabled
        ? colorScheme.surfaceContainerHighest
        : colorScheme.surface;
    final textColor = !enabled
        ? Theme.of(context).disabledColor
        : colorScheme.onSurface;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: kMinInteractiveDimension),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: BorderRadius.circular(context.radii.md),
          border: Border.all(color: borderColor, width: isActive ? 2 : 1),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: spacing.sm,
            horizontal: spacing.xs,
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                character,
                style: context.textTheme.titleLarge?.copyWith(color: textColor),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
