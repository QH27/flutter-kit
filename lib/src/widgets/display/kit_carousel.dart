import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';

/// Băng chuyền cuộn ngang theo Material 3, hỗ trợ kích thước cố định hoặc theo tỷ lệ trọng số.
class KitCarousel extends StatefulWidget {
  const KitCarousel({
    super.key,
    required this.height,
    required this.children,
    this.itemExtent,
    this.flexWeights,
    this.shrinkExtent = 0,
    this.itemSnapping = true,
    this.padding,
    this.borderRadius,
    this.onTap,
    this.onIndexChanged,
    this.controller,
    this.showIndicator = false,
    this.indicatorSemanticsBuilder,
  }) : assert(height > 0, 'height phải lớn hơn 0.'),
       assert(
         (itemExtent != null) != (flexWeights != null),
         'Chỉ truyền đúng một trong itemExtent hoặc flexWeights.',
       ),
       assert(
         itemExtent == null || itemExtent > 0,
         'itemExtent phải lớn hơn 0.',
       ),
       assert(
         flexWeights == null || flexWeights.length > 0,
         'flexWeights không được rỗng.',
       );

  /// Chiều cao cố định của vùng carousel.
  final double height;

  /// Danh sách phần tử hiển thị trong carousel.
  final List<Widget> children;

  /// Chiều rộng cố định của mỗi phần tử (dùng [CarouselView]).
  final double? itemExtent;

  /// Danh sách trọng số tương đối của các phần tử hiển thị cùng lúc (dùng [CarouselView.weighted]).
  final List<int>? flexWeights;

  /// Kích thước co nhỏ tối thiểu của phần tử ở mép vùng nhìn thấy.
  final double shrinkExtent;

  /// Tự động bám vào phần tử gần nhất khi dừng cuộn.
  final bool itemSnapping;

  /// Khoảng đệm xung quanh mỗi phần tử.
  final EdgeInsets? padding;

  /// Bán kính bo góc của mỗi phần tử, mặc định dùng `context.radii.lg`.
  final double? borderRadius;

  /// Callback khi người dùng chạm vào phần tử tại vị trí `index`.
  final ValueChanged<int>? onTap;

  /// Callback khi chỉ số phần tử đầu tiên đang hiển thị thay đổi.
  final ValueChanged<int>? onIndexChanged;

  /// Bộ điều khiển vị trí cuộn của carousel.
  final CarouselController? controller;

  /// Hiển thị thanh chấm chỉ báo vị trí hiện tại bên dưới carousel.
  final bool showIndicator;

  /// Hàm tạo nhãn ngữ nghĩa cho thanh chỉ báo (nhận `current` và `total`).
  final String Function(int current, int total)? indicatorSemanticsBuilder;

  @override
  State<KitCarousel> createState() => _KitCarouselState();
}

class _KitCarouselState extends State<KitCarousel> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = _clampIndex(widget.controller?.initialItem ?? 0);
  }

  @override
  void didUpdateWidget(covariant KitCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.children.length != oldWidget.children.length) {
      _currentIndex = _clampIndex(_currentIndex);
    } else if (widget.controller != oldWidget.controller) {
      final controller = widget.controller;
      if (controller != null && !controller.hasClients) {
        _currentIndex = _clampIndex(controller.initialItem);
      }
    }
  }

  int _clampIndex(int index) {
    if (widget.children.isEmpty) return 0;
    return index.clamp(0, widget.children.length - 1);
  }

  void _handleIndexChanged(int index) {
    final next = _clampIndex(index);
    if (next != _currentIndex) {
      setState(() => _currentIndex = next);
    }
    widget.onIndexChanged?.call(next);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.children.isEmpty) {
      return const SizedBox.shrink();
    }

    final spacing = context.spacing;
    final colorScheme = context.colorScheme;
    final radii = context.radii;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius ?? radii.lg),
    );

    final Widget carousel;
    if (widget.itemExtent case final itemExtent?) {
      carousel = CarouselView(
        itemExtent: itemExtent,
        shrinkExtent: widget.shrinkExtent,
        itemSnapping: widget.itemSnapping,
        padding: widget.padding,
        shape: shape,
        controller: widget.controller,
        onTap: widget.onTap,
        onIndexChanged: _handleIndexChanged,
        children: widget.children,
      );
    } else if (widget.flexWeights case final flexWeights?) {
      carousel = CarouselView.weighted(
        flexWeights: flexWeights,
        shrinkExtent: widget.shrinkExtent,
        itemSnapping: widget.itemSnapping,
        padding: widget.padding,
        shape: shape,
        controller: widget.controller,
        onTap: widget.onTap,
        onIndexChanged: _handleIndexChanged,
        children: widget.children,
      );
    } else {
      return const SizedBox.shrink();
    }

    final boundedCarousel = SizedBox(height: widget.height, child: carousel);
    if (!widget.showIndicator || widget.children.length <= 1) {
      return boundedCarousel;
    }

    final total = widget.children.length;
    final current = _clampIndex(_currentIndex);
    final duration = context.durations.fast;
    final semanticsLabel = widget.indicatorSemanticsBuilder?.call(
      current,
      total,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: spacing.sm,
      children: [
        boundedCarousel,
        Semantics(
          label: semanticsLabel,
          liveRegion: semanticsLabel != null,
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: spacing.xs,
            runSpacing: spacing.xs,
            children: [
              for (var i = 0; i < total; i++)
                AnimatedContainer(
                  duration: duration,
                  curve: Curves.easeOut,
                  width: i == current ? spacing.lg : spacing.sm,
                  height: spacing.sm,
                  decoration: BoxDecoration(
                    color: i == current
                        ? colorScheme.primary
                        : colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(radii.xl),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
