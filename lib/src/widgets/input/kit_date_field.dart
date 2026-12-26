import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Trường chọn một ngày dùng trong [Form], mở hộp thoại lịch khi chạm.
class KitDateField extends StatelessWidget {
  const KitDateField({
    super.key,
    this.value,
    required this.firstDate,
    required this.lastDate,
    required this.onChanged,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.helpText,
    this.cancelText,
    this.confirmText,
    this.formatDate,
    this.showClearButton = false,
    this.clearSemanticsLabel,
    this.enabled = true,
    this.validator,
    this.autovalidateMode,
  }) : assert(
         !showClearButton || clearSemanticsLabel != null,
         'Khi showClearButton là true cần truyền clearSemanticsLabel.',
       );

  final DateTime? value;
  final DateTime firstDate;
  final DateTime lastDate;
  final ValueChanged<DateTime?>? onChanged;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final String? helpText;
  final String? cancelText;
  final String? confirmText;
  final String Function(DateTime date)? formatDate;
  final bool showClearButton;
  final String? clearSemanticsLabel;
  final bool enabled;
  final FormFieldValidator<DateTime>? validator;
  final AutovalidateMode? autovalidateMode;

  Future<void> _pickDate(
    BuildContext context,
    FormFieldState<DateTime> field,
  ) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _clampDate(value ?? DateTime.now(), firstDate, lastDate),
      firstDate: firstDate,
      lastDate: lastDate,
      helpText: helpText,
      cancelText: cancelText,
      confirmText: confirmText,
    );
    if (picked == null) return;
    if (field.mounted) {
      field.didChange(picked);
    }
    onChanged?.call(picked);
  }

  @override
  Widget build(BuildContext context) {
    assert(!firstDate.isAfter(lastDate), 'firstDate không được sau lastDate.');
    final formatter = formatDate ?? _defaultFormatDate;
    final formattedValue = switch (value) {
      final date? => formatter(date),
      null => null,
    };

    return _SyncedFormField<DateTime>(
      value: value,
      enabled: enabled,
      validator: validator,
      autovalidateMode: autovalidateMode,
      builder: (field) => _PickerFieldDecorator(
        displayText: formattedValue ?? hint,
        hasValue: formattedValue != null,
        label: label,
        helperText: helperText,
        errorText: errorText ?? field.errorText,
        enabled: enabled,
        showClearButton: showClearButton && enabled && value != null,
        clearSemanticsLabel: clearSemanticsLabel,
        onClear: () {
          field.didChange(null);
          onChanged?.call(null);
        },
        onTap: () => _pickDate(context, field),
      ),
    );
  }
}

/// Trường chọn khoảng ngày dùng trong [Form], mở hộp thoại chọn khoảng ngày khi chạm.
class KitDateRangeField extends StatelessWidget {
  const KitDateRangeField({
    super.key,
    this.value,
    required this.firstDate,
    required this.lastDate,
    required this.onChanged,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.helpText,
    this.cancelText,
    this.confirmText,
    this.saveText,
    this.formatDate,
    this.formatRange,
    this.showClearButton = false,
    this.clearSemanticsLabel,
    this.enabled = true,
    this.validator,
    this.autovalidateMode,
  }) : assert(
         !showClearButton || clearSemanticsLabel != null,
         'Khi showClearButton là true cần truyền clearSemanticsLabel.',
       );

  final DateTimeRange? value;
  final DateTime firstDate;
  final DateTime lastDate;
  final ValueChanged<DateTimeRange?>? onChanged;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final String? helpText;
  final String? cancelText;
  final String? confirmText;
  final String? saveText;
  final String Function(DateTime date)? formatDate;
  final String Function(DateTimeRange range)? formatRange;
  final bool showClearButton;
  final String? clearSemanticsLabel;
  final bool enabled;
  final FormFieldValidator<DateTimeRange>? validator;
  final AutovalidateMode? autovalidateMode;

  Future<void> _pickRange(
    BuildContext context,
    FormFieldState<DateTimeRange> field,
  ) async {
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: _clampDateRange(value, firstDate, lastDate),
      firstDate: firstDate,
      lastDate: lastDate,
      helpText: helpText,
      cancelText: cancelText,
      confirmText: confirmText,
      saveText: saveText,
    );
    if (picked == null) return;
    if (field.mounted) {
      field.didChange(picked);
    }
    onChanged?.call(picked);
  }

  @override
  Widget build(BuildContext context) {
    assert(!firstDate.isAfter(lastDate), 'firstDate không được sau lastDate.');
    final formatter = formatDate ?? _defaultFormatDate;
    final formattedValue = switch (value) {
      final range? =>
        formatRange?.call(range) ??
            '${formatter(range.start)} - ${formatter(range.end)}',
      null => null,
    };

    return _SyncedFormField<DateTimeRange>(
      value: value,
      enabled: enabled,
      validator: validator,
      autovalidateMode: autovalidateMode,
      builder: (field) => _PickerFieldDecorator(
        displayText: formattedValue ?? hint,
        hasValue: formattedValue != null,
        label: label,
        helperText: helperText,
        errorText: errorText ?? field.errorText,
        enabled: enabled,
        showClearButton: showClearButton && enabled && value != null,
        clearSemanticsLabel: clearSemanticsLabel,
        onClear: () {
          field.didChange(null);
          onChanged?.call(null);
        },
        onTap: () => _pickRange(context, field),
      ),
    );
  }
}

class _PickerFieldDecorator extends StatelessWidget {
  const _PickerFieldDecorator({
    required this.displayText,
    required this.hasValue,
    required this.label,
    required this.helperText,
    required this.errorText,
    required this.enabled,
    required this.showClearButton,
    required this.clearSemanticsLabel,
    required this.onClear,
    required this.onTap,
  });

  final String? displayText;
  final bool hasValue;
  final String? label;
  final String? helperText;
  final String? errorText;
  final bool enabled;
  final bool showClearButton;
  final String? clearSemanticsLabel;
  final VoidCallback onClear;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radius = BorderRadius.circular(context.radii.md);

    final textStyle = switch ((displayText, hasValue, enabled)) {
      (null, _, _) => context.textTheme.bodyLarge,
      (_, _, false) => context.textTheme.bodyLarge?.copyWith(
        color: Theme.of(context).disabledColor,
      ),
      (_, true, true) => context.textTheme.bodyLarge,
      (_, false, true) => context.textTheme.bodyLarge?.copyWith(
        color: context.colorScheme.onSurfaceVariant,
      ),
    };

    const calendarIcon = Icon(Icons.calendar_today_outlined);
    final Widget suffixIcon = showClearButton
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.close),
                tooltip: clearSemanticsLabel,
                constraints: const BoxConstraints(
                  minWidth: kMinInteractiveDimension,
                  minHeight: kMinInteractiveDimension,
                ),
                onPressed: onClear,
              ),
              Padding(
                padding: EdgeInsets.only(right: spacing.sm),
                child: calendarIcon,
              ),
            ],
          )
        : calendarIcon;

    return InkWell(
      borderRadius: radius,
      onTap: enabled ? onTap : null,
      child: InputDecorator(
        isEmpty: displayText == null,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: radius),
          contentPadding: EdgeInsets.symmetric(
            horizontal: spacing.md,
            vertical: spacing.md,
          ),
          labelText: label,
          helperText: helperText,
          errorText: errorText,
          helperMaxLines: 2,
          errorMaxLines: 2,
          suffixIcon: suffixIcon,
          enabled: enabled,
        ),
        child: Text(displayText ?? '', style: textStyle),
      ),
    );
  }
}

class _SyncedFormField<T> extends FormField<T> {
  const _SyncedFormField({
    required T? value,
    required super.enabled,
    super.validator,
    super.autovalidateMode,
    required super.builder,
  }) : super(initialValue: value);

  @override
  FormFieldState<T> createState() => _SyncedFormFieldState<T>();
}

class _SyncedFormFieldState<T> extends FormFieldState<T> {
  @override
  void didUpdateWidget(covariant _SyncedFormField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue &&
        value != widget.initialValue) {
      setValue(widget.initialValue);
    }
  }
}

String _defaultFormatDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  final year = date.year.toString().padLeft(4, '0');
  return '$day/$month/$year';
}

DateTime _clampDate(DateTime date, DateTime firstDate, DateTime lastDate) {
  final target = DateUtils.dateOnly(date);
  final minDate = DateUtils.dateOnly(firstDate);
  final maxDate = DateUtils.dateOnly(lastDate);
  if (target.isBefore(minDate)) return minDate;
  if (target.isAfter(maxDate)) return maxDate;
  return target;
}

DateTimeRange? _clampDateRange(
  DateTimeRange? range,
  DateTime firstDate,
  DateTime lastDate,
) {
  if (range == null) return null;
  final start = _clampDate(range.start, firstDate, lastDate);
  final end = _clampDate(range.end, firstDate, lastDate);
  return start.isAfter(end)
      ? DateTimeRange(start: start, end: start)
      : DateTimeRange(start: start, end: end);
}
