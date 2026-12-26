import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Hiển thị văn bản có thể thu gọn theo số dòng và mở rộng để xem toàn bộ.
class KitExpandableText extends StatefulWidget {
  const KitExpandableText({
    super.key,
    required this.text,
    required this.expandLabel,
    required this.collapseLabel,
    this.trimLines = 3,
    this.initiallyExpanded = false,
    this.style,
    this.toggleStyle,
    this.textAlign,
    this.onExpandedChanged,
  }) : assert(trimLines >= 1, 'trimLines phải lớn hơn hoặc bằng 1.');

  /// Nội dung văn bản cần hiển thị.
  final String text;

  /// Nhãn nút mở rộng khi văn bản đang bị cắt.
  final String expandLabel;

  /// Nhãn nút thu gọn khi văn bản đang mở rộng.
  final String collapseLabel;

  /// Số dòng tối đa khi thu gọn.
  final int trimLines;

  /// Trạng thái mở rộng ban đầu.
  final bool initiallyExpanded;

  /// Kiểu chữ tùy chỉnh cho nội dung văn bản.
  final TextStyle? style;

  /// Kiểu chữ tùy chỉnh cho nút mở rộng/thu gọn.
  final TextStyle? toggleStyle;

  /// Căn lề văn bản.
  final TextAlign? textAlign;

  /// Callback được gọi mỗi khi trạng thái mở rộng thay đổi.
  final ValueChanged<bool>? onExpandedChanged;

  @override
  State<KitExpandableText> createState() => _KitExpandableTextState();
}

class _KitExpandableTextState extends State<KitExpandableText> {
  late bool _expanded;

  @override
  void initState() {
    super.initState();
    _expanded = widget.initiallyExpanded;
  }

  void _toggle() {
    final next = !_expanded;
    setState(() => _expanded = next);
    widget.onExpandedChanged?.call(next);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.text.isEmpty) {
      return const SizedBox.shrink();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final defaultStyle = DefaultTextStyle.of(context);
        final effectiveStyle = defaultStyle.style.merge(
          widget.style ?? context.textTheme.bodyMedium,
        );
        final textScaler = MediaQuery.textScalerOf(context);
        final textDirection = Directionality.of(context);
        final locale = Localizations.maybeLocaleOf(context);
        final effectiveTextAlign =
            widget.textAlign ?? defaultStyle.textAlign ?? TextAlign.start;

        final painter = TextPainter(
          text: TextSpan(text: widget.text, style: effectiveStyle),
          maxLines: widget.trimLines,
          textDirection: textDirection,
          textScaler: textScaler,
          locale: locale,
          textAlign: effectiveTextAlign,
          textWidthBasis: defaultStyle.textWidthBasis,
          textHeightBehavior: defaultStyle.textHeightBehavior,
        );
        final bool hasOverflow;
        try {
          painter.layout(
            maxWidth: constraints.maxWidth.isFinite
                ? constraints.maxWidth
                : double.infinity,
          );
          hasOverflow = painter.didExceedMaxLines;
        } finally {
          painter.dispose();
        }

        final textWidget = Text(
          widget.text,
          style: effectiveStyle,
          textAlign: widget.textAlign,
          maxLines: _expanded ? null : widget.trimLines,
          overflow: _expanded ? TextOverflow.visible : TextOverflow.ellipsis,
        );

        final duration = context.durations.fast;
        final animatedText = duration == Duration.zero
            ? textWidget
            : AnimatedSize(
                duration: duration,
                curve: Curves.easeOutCubic,
                alignment: Alignment.topLeft,
                child: textWidget,
              );

        if (!hasOverflow) {
          return animatedText;
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            animatedText,
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Semantics(
                expanded: _expanded,
                child: TextButton(
                  onPressed: _toggle,
                  style: TextButton.styleFrom(
                    foregroundColor: widget.toggleStyle?.color,
                    padding: EdgeInsets.symmetric(
                      horizontal: context.spacing.xs,
                    ),
                    minimumSize: const Size(
                      kMinInteractiveDimension,
                      kMinInteractiveDimension,
                    ),
                    tapTargetSize: MaterialTapTargetSize.padded,
                    textStyle: widget.toggleStyle,
                  ),
                  child: Text(
                    _expanded ? widget.collapseLabel : widget.expandLabel,
                    style: widget.toggleStyle,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
