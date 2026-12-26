import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'kit_text_field.dart';

/// Tiện ích chuẩn hoá, kiểm tra và định dạng số điện thoại di động Việt Nam.
abstract final class KitVnPhone {
  static final _nonDigitPattern = RegExp(r'[^0-9]');
  static final _validPattern = RegExp(r'^0(?:3|5|7|8|9)\d{8}$');

  /// Chuyển chuỗi bất kỳ về chuỗi chữ số chuẩn Việt Nam, tối đa 10 chữ số.
  ///
  /// Hỗ trợ tiền tố `+84`, `0084`, `84` (kể cả dạng `+84 0912...`).
  static String normalize(String input) {
    final normalized = _normalizeWithoutCap(input);
    return normalized.length > 10 ? normalized.substring(0, 10) : normalized;
  }

  /// Trả về `true` nếu [input] là số di động Việt Nam hợp lệ (đầu 03/05/07/08/09,
  /// đủ 10 chữ số sau khi chuẩn hoá tiền tố quốc gia).
  static bool isValid(String input) {
    return _validPattern.hasMatch(_normalizeWithoutCap(input));
  }

  /// Định dạng số điện thoại theo nhóm `0912 345 678`.
  static String format(String input) {
    final digits = normalize(input);
    if (digits.length <= 4) {
      return digits;
    }
    if (digits.length <= 7) {
      return '${digits.substring(0, 4)} ${digits.substring(4)}';
    }
    return '${digits.substring(0, 4)} ${digits.substring(4, 7)} '
        '${digits.substring(7)}';
  }

  static String _normalizeWithoutCap(String input) {
    final digits = input.replaceAll(_nonDigitPattern, '');
    final hasPlus84 = input.trimLeft().startsWith('+84');
    return _normalizeDigits(digits, hasPlus84: hasPlus84);
  }
}

String _normalizeDigits(String digits, {required bool hasPlus84}) {
  if (digits.startsWith('0084') && digits.length >= 13) {
    final rest = digits.substring(4);
    return rest.startsWith('0') ? rest : '0$rest';
  }
  if (digits.startsWith('84') && (digits.length >= 11 || hasPlus84)) {
    final rest = digits.substring(2);
    return rest.startsWith('0') ? rest : '0$rest';
  }
  return digits;
}

/// Định dạng số điện thoại Việt Nam theo nhóm `4-3-3` khi nhập liệu.
class KitVnPhoneInputFormatter extends TextInputFormatter {
  const KitVnPhoneInputFormatter();

  static final _nonDigitPattern = RegExp(r'[^0-9]');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var workingText = newValue.text;
    var rawCursor = newValue.selection.isValid
        ? newValue.selection.extentOffset.clamp(0, workingText.length)
        : workingText.length;

    // Khi xoá lùi ngay sau dấu cách phân nhóm, xoá luôn chữ số đứng trước đó.
    if (oldValue.selection.isCollapsed &&
        newValue.selection.isCollapsed &&
        newValue.text.length == oldValue.text.length - 1) {
      final deletedIndex = newValue.selection.baseOffset;
      if (deletedIndex > 0 &&
          deletedIndex < oldValue.text.length &&
          oldValue.selection.baseOffset == deletedIndex + 1 &&
          oldValue.text[deletedIndex] == ' ' &&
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

    final hasPlus84 = workingText.trimLeft().startsWith('+84');
    final unclamped = _normalizeDigits(rawDigits, hasPlus84: hasPlus84);
    final normalized = unclamped.length > 10
        ? unclamped.substring(0, 10)
        : unclamped;
    final prefixRemoved = rawDigits.length - unclamped.length;

    final rawDigitsBeforeCursor = workingText
        .substring(0, rawCursor.clamp(0, workingText.length))
        .replaceAll(_nonDigitPattern, '')
        .length;
    final digitsBeforeCursor = (rawDigitsBeforeCursor - prefixRemoved).clamp(
      0,
      normalized.length,
    );

    final formatted = KitVnPhone.format(normalized);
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

/// Ô nhập số điện thoại di động Việt Nam dựa trên [KitTextField].
class KitPhoneField extends StatelessWidget {
  const KitPhoneField({
    super.key,
    this.controller,
    this.initialValue,
    this.focusNode,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.invalidPhoneMessage,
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
  final String? invalidPhoneMessage;
  final bool showClearButton;
  final String? clearSemanticsLabel;
  final bool enabled;
  final bool readOnly;
  final TextInputAction? textInputAction;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode? autovalidateMode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final initial = initialValue;
    return KitTextField(
      controller: controller,
      initialValue: controller == null && initial != null
          ? KitVnPhone.format(initial)
          : null,
      focusNode: focusNode,
      label: label,
      hint: hint,
      helperText: helperText,
      errorText: errorText,
      showClearButton: showClearButton,
      clearSemanticsLabel: clearSemanticsLabel,
      enabled: enabled,
      readOnly: readOnly,
      keyboardType: TextInputType.phone,
      textInputAction: textInputAction,
      autofillHints: const [AutofillHints.telephoneNumber],
      inputFormatters: const [KitVnPhoneInputFormatter()],
      validator: validator == null && invalidPhoneMessage == null
          ? null
          : (value) {
              final raw = value ?? '';
              final normalized = KitVnPhone.normalize(raw);
              if (validator case final customValidator?) {
                final error = customValidator(normalized);
                if (error != null) {
                  return error;
                }
              }
              if (invalidPhoneMessage case final message?) {
                if (raw.trim().isNotEmpty && !KitVnPhone.isValid(raw)) {
                  return message;
                }
              }
              return null;
            },
      autovalidateMode: autovalidateMode,
      onChanged: onChanged == null
          ? null
          : (raw) => onChanged?.call(KitVnPhone.normalize(raw)),
      onSubmitted: onSubmitted == null
          ? null
          : (raw) => onSubmitted?.call(KitVnPhone.normalize(raw)),
    );
  }
}
