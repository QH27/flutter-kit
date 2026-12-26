import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';
import '../../utils/num_x.dart';
import 'kit_text_field.dart';

/// Định dạng số tiền VND theo thời gian thực khi người dùng nhập liệu.
class KitVndInputFormatter extends TextInputFormatter {
  const KitVndInputFormatter({
    this.maxAmount = 999999999999,
    this.separator = '.',
  }) : assert(maxAmount >= 0, 'maxAmount không được âm.');

  /// Số tiền tối đa được phép nhập.
  final int maxAmount;

  /// Ký tự phân cách hàng nghìn.
  final String separator;

  static final _nonDigitPattern = RegExp(r'[^0-9]');
  static final _leadingZeroPattern = RegExp(r'^0+');

  /// Tách toàn bộ chữ số trong [text] và chuyển thành số nguyên đồng.
  ///
  /// Trả về `null` nếu [text] không chứa chữ số hoặc vượt phạm vi `int`.
  static int? parse(String text) {
    final digits = text.replaceAll(_nonDigitPattern, '');
    if (digits.isEmpty) {
      return null;
    }
    return int.tryParse(digits);
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var workingText = newValue.text;
    var rawCursor = newValue.selection.isValid
        ? newValue.selection.extentOffset.clamp(0, workingText.length)
        : workingText.length;

    // Khi xoá lùi ngay sau dấu phân cách, xoá luôn chữ số đứng trước nó
    // để người dùng không bị kẹt con trỏ.
    if (separator.length == 1 &&
        oldValue.selection.isCollapsed &&
        newValue.selection.isCollapsed &&
        newValue.text.length == oldValue.text.length - 1) {
      final deletedIndex = newValue.selection.baseOffset;
      if (deletedIndex > 0 &&
          deletedIndex < oldValue.text.length &&
          oldValue.selection.baseOffset == deletedIndex + 1 &&
          oldValue.text[deletedIndex] == separator &&
          oldValue.text.replaceRange(deletedIndex, deletedIndex + 1, '') ==
              newValue.text) {
        final removeIndex = _lastDigitIndexBefore(workingText, deletedIndex);
        if (removeIndex != null) {
          workingText = workingText.replaceRange(
            removeIndex,
            removeIndex + 1,
            '',
          );
          rawCursor = removeIndex;
        }
      }
    }

    final rawDigits = workingText.replaceAll(_nonDigitPattern, '');
    if (rawDigits.isEmpty) {
      return TextEditingValue.empty;
    }

    final rawDigitsBeforeCursor = workingText
        .substring(0, rawCursor.clamp(0, workingText.length))
        .replaceAll(_nonDigitPattern, '')
        .length;

    final strippedDigits = rawDigits.replaceFirst(_leadingZeroPattern, '');
    final normalizedDigits = strippedDigits.isEmpty ? '0' : strippedDigits;
    final removedLeadingZeros = rawDigits.length - normalizedDigits.length;

    final amount = int.tryParse(normalizedDigits);
    if (amount == null || amount > maxAmount) {
      return oldValue;
    }

    final formatted = amount.formatThousands(separator: separator);
    final digitsBeforeCursor = (rawDigitsBeforeCursor - removedLeadingZeros)
        .clamp(0, normalizedDigits.length);
    final newOffset = _offsetForDigitCount(formatted, digitsBeforeCursor);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: newOffset),
    );
  }
}

int? _lastDigitIndexBefore(String text, int exclusiveEnd) {
  final end = exclusiveEnd.clamp(0, text.length);
  for (var i = end - 1; i >= 0; i--) {
    final code = text.codeUnitAt(i);
    if (code >= 0x30 && code <= 0x39) {
      return i;
    }
  }
  return null;
}

int _offsetForDigitCount(String text, int targetDigitCount) {
  if (targetDigitCount <= 0) {
    return 0;
  }
  var digitsSeen = 0;
  for (var i = 0; i < text.length; i++) {
    final code = text.codeUnitAt(i);
    if (code >= 0x30 && code <= 0x39) {
      digitsSeen++;
      if (digitsSeen == targetDigitCount) {
        return i + 1;
      }
    }
  }
  return text.length;
}

/// Ô nhập số tiền VND dựa trên [KitTextField], tự định dạng hàng nghìn và trả
/// về giá trị nguyên `int?` (đơn vị đồng).
class KitMoneyField extends StatefulWidget {
  const KitMoneyField({
    super.key,
    this.controller,
    this.initialAmount,
    this.focusNode,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.currencySymbol = '₫',
    this.maxAmount = 999999999999,
    this.showClearButton = false,
    this.clearSemanticsLabel,
    this.enabled = true,
    this.readOnly = false,
    this.textInputAction,
    this.validator,
    this.autovalidateMode,
    this.onChanged,
    this.onSubmitted,
  }) : assert(
         controller == null || initialAmount == null,
         'Không truyền đồng thời controller và initialAmount.',
       ),
       assert(
         initialAmount == null || initialAmount >= 0,
         'initialAmount không được âm.',
       ),
       assert(maxAmount >= 0, 'maxAmount không được âm.'),
       assert(
         !showClearButton || clearSemanticsLabel != null,
         'Khi showClearButton là true cần truyền clearSemanticsLabel.',
       );

  final TextEditingController? controller;
  final int? initialAmount;
  final FocusNode? focusNode;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final String currencySymbol;
  final int maxAmount;
  final bool showClearButton;
  final String? clearSemanticsLabel;
  final bool enabled;
  final bool readOnly;
  final TextInputAction? textInputAction;
  final String? Function(int? amount)? validator;
  final AutovalidateMode? autovalidateMode;
  final ValueChanged<int?>? onChanged;
  final ValueChanged<int?>? onSubmitted;

  @override
  State<KitMoneyField> createState() => _KitMoneyFieldState();
}

class _KitMoneyFieldState extends State<KitMoneyField> {
  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final symbolColor = widget.enabled
        ? context.colorScheme.onSurfaceVariant
        : Theme.of(context).disabledColor;
    final suffix = widget.currencySymbol.isEmpty
        ? null
        : Padding(
            padding: EdgeInsets.only(left: spacing.xs, right: spacing.md),
            child: Align(
              alignment: Alignment.center,
              widthFactor: 1,
              heightFactor: 1,
              child: Text(
                widget.currencySymbol,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: symbolColor,
                ),
              ),
            ),
          );

    return KitTextField(
      controller: widget.controller,
      initialValue: widget.controller == null
          ? widget.initialAmount?.formatThousands()
          : null,
      focusNode: widget.focusNode,
      label: widget.label,
      hint: widget.hint,
      helperText: widget.helperText,
      errorText: widget.errorText,
      suffixIcon: suffix,
      showClearButton: widget.showClearButton,
      clearSemanticsLabel: widget.clearSemanticsLabel,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      keyboardType: TextInputType.number,
      textInputAction: widget.textInputAction,
      inputFormatters: [KitVndInputFormatter(maxAmount: widget.maxAmount)],
      validator: widget.validator == null
          ? null
          : (value) => widget.validator?.call(
              value == null ? null : KitVndInputFormatter.parse(value),
            ),
      autovalidateMode: widget.autovalidateMode,
      onChanged: widget.onChanged == null
          ? null
          : (value) =>
                widget.onChanged?.call(KitVndInputFormatter.parse(value)),
      onSubmitted: widget.onSubmitted == null
          ? null
          : (value) =>
                widget.onSubmitted?.call(KitVndInputFormatter.parse(value)),
    );
  }
}
