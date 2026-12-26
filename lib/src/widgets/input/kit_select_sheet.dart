import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';
import '../../utils/string_x.dart';
import '../display/kit_button.dart';
import '../feedback/kit_empty_state.dart';
import 'kit_search_field.dart';

/// Một lựa chọn hiển thị trong [showKitSelectSheet], [showKitMultiSelectSheet]
/// và [KitSelectField].
class KitSelectOption<T> {
  const KitSelectOption({
    required this.value,
    required this.label,
    this.subtitle,
    this.leading,
    this.enabled = true,
  });

  /// Giá trị đại diện khi lựa chọn được chọn.
  final T value;

  /// Nhãn chính hiển thị trên dòng lựa chọn.
  final String label;

  /// Mô tả phụ tuỳ chọn bên dưới nhãn chính.
  final String? subtitle;

  /// Widget đặt ở đầu dòng lựa chọn.
  final Widget? leading;

  /// Cho phép người dùng chạm để chọn hay không.
  final bool enabled;
}

/// Mở bottom sheet cho phép chọn một mục trong danh sách [options].
Future<T?> showKitSelectSheet<T>({
  required BuildContext context,
  required String title,
  required List<KitSelectOption<T>> options,
  T? selectedValue,
  bool searchable = false,
  String? searchHintText,
  String? clearSemanticsLabel,
  String? emptyTitle,
}) {
  assert(
    !searchable ||
        (searchHintText != null &&
            clearSemanticsLabel != null &&
            emptyTitle != null),
    'Khi searchable là true cần truyền searchHintText, clearSemanticsLabel và emptyTitle.',
  );

  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(context.radii.xl),
      ),
    ),
    builder: (sheetContext) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
        ),
        child: SafeArea(
          top: false,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.75,
            ),
            child: _KitSingleSelectSheetBody<T>(
              title: title,
              options: options,
              selectedValue: selectedValue,
              searchable: searchable,
              searchHintText: searchHintText,
              clearSemanticsLabel: clearSemanticsLabel,
              emptyTitle: emptyTitle,
            ),
          ),
        ),
      );
    },
  );
}

/// Mở bottom sheet cho phép chọn nhiều mục trong danh sách [options].
Future<List<T>?> showKitMultiSelectSheet<T>({
  required BuildContext context,
  required String title,
  required List<KitSelectOption<T>> options,
  List<T> selectedValues = const [],
  required String confirmLabel,
  bool searchable = false,
  String? searchHintText,
  String? clearSemanticsLabel,
  String? emptyTitle,
}) {
  assert(
    !searchable ||
        (searchHintText != null &&
            clearSemanticsLabel != null &&
            emptyTitle != null),
    'Khi searchable là true cần truyền searchHintText, clearSemanticsLabel và emptyTitle.',
  );

  return showModalBottomSheet<List<T>>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(context.radii.xl),
      ),
    ),
    builder: (sheetContext) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
        ),
        child: SafeArea(
          top: false,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.75,
            ),
            child: _KitMultiSelectSheetBody<T>(
              title: title,
              options: options,
              selectedValues: selectedValues,
              confirmLabel: confirmLabel,
              searchable: searchable,
              searchHintText: searchHintText,
              clearSemanticsLabel: clearSemanticsLabel,
              emptyTitle: emptyTitle,
            ),
          ),
        ),
      );
    },
  );
}

/// Trường chọn giá trị dùng trong [Form], mở [showKitSelectSheet] khi chạm.
class KitSelectField<T> extends StatelessWidget {
  const KitSelectField({
    super.key,
    this.value,
    required this.options,
    required this.onChanged,
    this.sheetTitle,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.searchable = false,
    this.searchHintText,
    this.clearSemanticsLabel,
    this.emptyTitle,
    this.enabled = true,
    this.validator,
    this.autovalidateMode,
  }) : assert(
         sheetTitle != null || label != null,
         'Cần truyền sheetTitle hoặc label cho tiêu đề sheet.',
       ),
       assert(
         !searchable ||
             (searchHintText != null &&
                 clearSemanticsLabel != null &&
                 emptyTitle != null),
         'Khi searchable là true cần truyền searchHintText, clearSemanticsLabel và emptyTitle.',
       );

  final T? value;
  final List<KitSelectOption<T>> options;
  final ValueChanged<T?>? onChanged;
  final String? sheetTitle;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final Widget? prefixIcon;
  final bool searchable;
  final String? searchHintText;
  final String? clearSemanticsLabel;
  final String? emptyTitle;
  final bool enabled;
  final FormFieldValidator<T>? validator;
  final AutovalidateMode? autovalidateMode;

  String? _resolveSelectedLabel() {
    if (value == null) return null;
    for (final option in options) {
      if (option.value == value) {
        return option.label;
      }
    }
    return null;
  }

  Future<void> _openSheet(BuildContext context, FormFieldState<T> field) async {
    final resolvedTitle = sheetTitle ?? label;
    if (resolvedTitle == null) return;
    final picked = await showKitSelectSheet<T>(
      context: context,
      title: resolvedTitle,
      options: options,
      selectedValue: value,
      searchable: searchable,
      searchHintText: searchHintText,
      clearSemanticsLabel: clearSemanticsLabel,
      emptyTitle: emptyTitle,
    );
    if (picked == null) return;
    if (field.mounted) {
      field.didChange(picked);
    }
    onChanged?.call(picked);
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radius = BorderRadius.circular(context.radii.md);
    final selectedLabel = _resolveSelectedLabel();
    final displayText = selectedLabel ?? hint;
    final textStyle = switch ((displayText, selectedLabel != null, enabled)) {
      (null, _, _) => context.textTheme.bodyLarge,
      (_, _, false) => context.textTheme.bodyLarge?.copyWith(
        color: Theme.of(context).disabledColor,
      ),
      (_, true, true) => context.textTheme.bodyLarge,
      (_, false, true) => context.textTheme.bodyLarge?.copyWith(
        color: context.colorScheme.onSurfaceVariant,
      ),
    };

    return _SyncedFormField<T>(
      value: value,
      enabled: enabled,
      validator: validator,
      autovalidateMode: autovalidateMode,
      builder: (field) {
        return InkWell(
          borderRadius: radius,
          onTap: enabled ? () => _openSheet(context, field) : null,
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
              errorText: errorText ?? field.errorText,
              helperMaxLines: 2,
              errorMaxLines: 2,
              prefixIcon: prefixIcon,
              suffixIcon: const Icon(Icons.keyboard_arrow_down),
              enabled: enabled,
            ),
            child: Text(displayText ?? '', style: textStyle),
          ),
        );
      },
    );
  }
}

class _KitSingleSelectSheetBody<T> extends StatefulWidget {
  const _KitSingleSelectSheetBody({
    required this.title,
    required this.options,
    required this.selectedValue,
    required this.searchable,
    required this.searchHintText,
    required this.clearSemanticsLabel,
    required this.emptyTitle,
  });

  final String title;
  final List<KitSelectOption<T>> options;
  final T? selectedValue;
  final bool searchable;
  final String? searchHintText;
  final String? clearSemanticsLabel;
  final String? emptyTitle;

  @override
  State<_KitSingleSelectSheetBody<T>> createState() =>
      _KitSingleSelectSheetBodyState<T>();
}

class _KitSingleSelectSheetBodyState<T>
    extends State<_KitSingleSelectSheetBody<T>> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = _filterOptions(widget.options, _query);
    return _SelectSheetScaffold(
      title: widget.title,
      searchable: widget.searchable,
      searchHintText: widget.searchHintText,
      clearSemanticsLabel: widget.clearSemanticsLabel,
      onQueryChanged: (query) => setState(() => _query = query),
      listChild: filtered.isEmpty
          ? _buildEmptyState(widget.emptyTitle)
          : ListView.builder(
              shrinkWrap: true,
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final option = filtered[index];
                final isSelected = option.value == widget.selectedValue;
                return ListTile(
                  enabled: option.enabled,
                  selected: isSelected,
                  leading: option.leading,
                  title: Text(option.label),
                  subtitle: switch (option.subtitle) {
                    final text? => Text(text),
                    null => null,
                  },
                  trailing: isSelected
                      ? Icon(Icons.check, color: context.colorScheme.primary)
                      : null,
                  onTap: option.enabled
                      ? () => Navigator.of(context).pop(option.value)
                      : null,
                );
              },
            ),
    );
  }
}

class _KitMultiSelectSheetBody<T> extends StatefulWidget {
  const _KitMultiSelectSheetBody({
    required this.title,
    required this.options,
    required this.selectedValues,
    required this.confirmLabel,
    required this.searchable,
    required this.searchHintText,
    required this.clearSemanticsLabel,
    required this.emptyTitle,
  });

  final String title;
  final List<KitSelectOption<T>> options;
  final List<T> selectedValues;
  final String confirmLabel;
  final bool searchable;
  final String? searchHintText;
  final String? clearSemanticsLabel;
  final String? emptyTitle;

  @override
  State<_KitMultiSelectSheetBody<T>> createState() =>
      _KitMultiSelectSheetBodyState<T>();
}

class _KitMultiSelectSheetBodyState<T>
    extends State<_KitMultiSelectSheetBody<T>> {
  late final Set<T> _selected = Set<T>.of(widget.selectedValues);
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = _filterOptions(widget.options, _query);
    return _SelectSheetScaffold(
      title: widget.title,
      searchable: widget.searchable,
      searchHintText: widget.searchHintText,
      clearSemanticsLabel: widget.clearSemanticsLabel,
      onQueryChanged: (query) => setState(() => _query = query),
      listChild: filtered.isEmpty
          ? _buildEmptyState(widget.emptyTitle)
          : ListView.builder(
              shrinkWrap: true,
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final option = filtered[index];
                final isChecked = _selected.contains(option.value);
                return CheckboxListTile(
                  value: isChecked,
                  enabled: option.enabled,
                  secondary: option.leading,
                  title: Text(option.label),
                  subtitle: switch (option.subtitle) {
                    final text? => Text(text),
                    null => null,
                  },
                  controlAffinity: ListTileControlAffinity.trailing,
                  onChanged: option.enabled
                      ? (checked) {
                          setState(() {
                            if (checked ?? false) {
                              _selected.add(option.value);
                            } else {
                              _selected.remove(option.value);
                            }
                          });
                        }
                      : null,
                );
              },
            ),
      footer: KitButton(
        label: widget.confirmLabel,
        isExpanded: true,
        onPressed: () => Navigator.of(context).pop(_selected.toList()),
      ),
    );
  }
}

class _SelectSheetScaffold extends StatelessWidget {
  const _SelectSheetScaffold({
    required this.title,
    required this.searchable,
    required this.searchHintText,
    required this.clearSemanticsLabel,
    required this.onQueryChanged,
    required this.listChild,
    this.footer,
  });

  final String title;
  final bool searchable;
  final String? searchHintText;
  final String? clearSemanticsLabel;
  final ValueChanged<String> onQueryChanged;
  final Widget listChild;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return LayoutBuilder(
      builder: (context, constraints) {
        final header = Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: spacing.sm,
          children: [
            Text(title, style: context.textTheme.titleLarge),
            if (searchable)
              if (searchHintText case final hint?)
                if (clearSemanticsLabel case final clearLabel?)
                  KitSearchField(
                    hintText: hint,
                    clearSemanticsLabel: clearLabel,
                    onChanged: onQueryChanged,
                  ),
          ],
        );

        final footerWidget = footer;
        // Khi bàn phím mở trên màn hình rất nhỏ + chữ phóng to, dùng
        // SingleChildScrollView tránh tràn phần đầu và nút xác nhận.
        final useCompactScroll =
            constraints.maxHeight.isFinite &&
            constraints.maxHeight < spacing.xl * 8;

        if (useCompactScroll) {
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              spacing.md,
              spacing.xs,
              spacing.md,
              spacing.md,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: spacing.sm,
              children: [
                header,
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: constraints.maxHeight * 0.5,
                  ),
                  child: listChild,
                ),
                ?footerWidget,
              ],
            ),
          );
        }

        return Padding(
          padding: EdgeInsets.fromLTRB(
            spacing.md,
            spacing.xs,
            spacing.md,
            spacing.md,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: spacing.sm,
            children: [
              header,
              Flexible(child: listChild),
              ?footerWidget,
            ],
          ),
        );
      },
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

List<KitSelectOption<T>> _filterOptions<T>(
  List<KitSelectOption<T>> options,
  String query,
) {
  if (query.trim().isEmpty) return options;
  return options
      .where(
        (option) =>
            option.label.containsNormalized(query) ||
            (option.subtitle?.containsNormalized(query) ?? false),
      )
      .toList();
}

Widget _buildEmptyState(String? emptyTitle) {
  if (emptyTitle case final title?) {
    return KitEmptyState(icon: Icons.search_off, title: title);
  }
  return const SizedBox.shrink();
}
