import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Ô nhập tìm kiếm theo Material 3, hỗ trợ debounce và nút xoá nhanh.
class KitSearchField extends StatefulWidget {
  const KitSearchField({
    super.key,
    this.controller,
    this.focusNode,
    required this.hintText,
    required this.clearSemanticsLabel,
    this.onChanged,
    this.onSubmitted,
    this.debounceDuration,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String hintText;
  final String clearSemanticsLabel;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Duration? debounceDuration;
  final bool enabled;
  final bool readOnly;
  final bool autofocus;

  @override
  State<KitSearchField> createState() => _KitSearchFieldState();
}

class _KitSearchFieldState extends State<KitSearchField> {
  TextEditingController? _internalController;
  Timer? _debounceTimer;

  TextEditingController get _effectiveController =>
      widget.controller ?? (_internalController ??= TextEditingController());

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TextEditingController();
    }
  }

  @override
  void didUpdateWidget(covariant KitSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      if (widget.controller == null) {
        _internalController ??= TextEditingController();
      } else {
        _internalController?.dispose();
        _internalController = null;
      }
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _internalController?.dispose();
    super.dispose();
  }

  void _handleChanged(String value) {
    _debounceTimer?.cancel();
    final debounce = widget.debounceDuration;
    if (debounce != null && debounce > Duration.zero) {
      _debounceTimer = Timer(debounce, () => widget.onChanged?.call(value));
    } else {
      widget.onChanged?.call(value);
    }
  }

  void _handleClear() {
    _debounceTimer?.cancel();
    _effectiveController.clear();
    widget.onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) {
    final controller = _effectiveController;
    return SearchBar(
      controller: controller,
      focusNode: widget.focusNode,
      hintText: widget.hintText,
      leading: const Icon(Icons.search),
      trailing: [
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, _) {
            if (value.text.isEmpty || !widget.enabled || widget.readOnly) {
              return const SizedBox.shrink();
            }
            return IconButton(
              icon: const Icon(Icons.close),
              tooltip: widget.clearSemanticsLabel,
              onPressed: _handleClear,
            );
          },
        ),
      ],
      onChanged: _handleChanged,
      onSubmitted: widget.onSubmitted,
      elevation: const WidgetStatePropertyAll(0),
      backgroundColor: WidgetStatePropertyAll(
        context.colorScheme.surfaceContainerHighest,
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.radii.xl),
        ),
      ),
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      autoFocus: widget.autofocus,
    );
  }
}
