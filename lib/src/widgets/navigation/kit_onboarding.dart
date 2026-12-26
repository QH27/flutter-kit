import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';
import '../display/kit_button.dart';

/// Nội dung một trang giới thiệu trong [KitOnboarding].
class KitOnboardingSlide {
  const KitOnboardingSlide({
    required this.visual,
    required this.title,
    required this.description,
  });

  final Widget visual;
  final String title;
  final String description;
}

/// Chuỗi màn hình giới thiệu dạng vuốt ngang kèm chỉ báo trang và nút điều hướng.
class KitOnboarding extends StatefulWidget {
  const KitOnboarding({
    super.key,
    required this.slides,
    required this.nextLabel,
    required this.doneLabel,
    required this.onDone,
    this.skipLabel,
    this.onSkip,
    this.onPageChanged,
    this.controller,
    this.pageIndicatorSemanticsBuilder,
  }) : assert(slides.length > 0, 'slides không được rỗng.'),
       assert(
         (skipLabel == null) == (onSkip == null),
         'skipLabel và onSkip phải truyền cùng nhau.',
       );

  final List<KitOnboardingSlide> slides;
  final String nextLabel;
  final String doneLabel;
  final VoidCallback onDone;
  final String? skipLabel;
  final VoidCallback? onSkip;
  final ValueChanged<int>? onPageChanged;
  final PageController? controller;

  /// Tạo nhãn ngữ nghĩa cho chỉ báo trang từ số trang hiện tại (bắt đầu từ 1)
  /// và tổng số trang.
  final String Function(int current, int total)? pageIndicatorSemanticsBuilder;

  @override
  State<KitOnboarding> createState() => _KitOnboardingState();
}

class _KitOnboardingState extends State<KitOnboarding> {
  PageController? _internalController;
  late int _currentPage;

  PageController get _effectiveController =>
      widget.controller ?? (_internalController ??= PageController());

  int _clampPage(int page) {
    if (page < 0) return 0;
    if (page >= widget.slides.length) return widget.slides.length - 1;
    return page;
  }

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = PageController();
    }
    _currentPage = _clampPage(widget.controller?.initialPage ?? 0);
  }

  @override
  void didUpdateWidget(covariant KitOnboarding oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      if (oldWidget.controller == null && widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      } else if (oldWidget.controller != null && widget.controller == null) {
        _internalController = PageController(
          initialPage: _clampPage(_currentPage),
        );
      }
      if (widget.controller case final external?) {
        final targetPage = external.hasClients
            ? (external.page?.round() ?? external.initialPage)
            : external.initialPage;
        _currentPage = _clampPage(targetPage);
      }
    } else if (widget.slides.length != oldWidget.slides.length) {
      _currentPage = _clampPage(_currentPage);
    }
  }

  @override
  void dispose() {
    _internalController?.dispose();
    super.dispose();
  }

  void _goNext() {
    final next = _currentPage + 1;
    if (next >= widget.slides.length) return;
    final duration = context.durations.normal;
    if (context.reduceMotion || duration == Duration.zero) {
      _effectiveController.jumpToPage(next);
    } else {
      _effectiveController.animateToPage(
        next,
        duration: duration,
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final spacing = context.spacing;
    final radii = context.radii;
    final textTheme = context.textTheme;
    final isLastPage = _currentPage >= widget.slides.length - 1;

    final dots = Wrap(
      alignment: WrapAlignment.center,
      spacing: spacing.xs,
      runSpacing: spacing.xs,
      children: [
        for (var i = 0; i < widget.slides.length; i++)
          AnimatedContainer(
            duration: context.durations.fast,
            curve: Curves.easeOutCubic,
            width: i == _currentPage ? spacing.lg : spacing.sm,
            height: spacing.sm,
            decoration: BoxDecoration(
              color: i == _currentPage
                  ? colorScheme.primary
                  : colorScheme.outlineVariant,
              borderRadius: BorderRadius.circular(radii.xl),
            ),
          ),
      ],
    );

    final indicator = switch (widget.pageIndicatorSemanticsBuilder) {
      final builder? => Semantics(
        label: builder(_currentPage + 1, widget.slides.length),
        excludeSemantics: true,
        child: dots,
      ),
      null => ExcludeSemantics(child: dots),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.skipLabel case final skipLabel?)
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: spacing.md,
              vertical: spacing.xs,
            ),
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: !isLastPage
                  ? TextButton(
                      onPressed: widget.onSkip,
                      style: TextButton.styleFrom(
                        minimumSize: const Size(
                          kMinInteractiveDimension,
                          kMinInteractiveDimension,
                        ),
                      ),
                      child: Text(skipLabel),
                    )
                  : const SizedBox(height: kMinInteractiveDimension),
            ),
          ),
        Expanded(
          child: PageView.builder(
            controller: _effectiveController,
            itemCount: widget.slides.length,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
              widget.onPageChanged?.call(index);
            },
            itemBuilder: (context, index) {
              final slide = widget.slides[index];
              return LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(spacing.lg),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          spacing: spacing.md,
                          children: [
                            slide.visual,
                            Text(
                              slide.title,
                              style: textTheme.headlineSmall,
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              slide.description,
                              style: textTheme.bodyLarge?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            spacing.lg,
            spacing.sm,
            spacing.lg,
            spacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: spacing.md,
            children: [
              indicator,
              KitButton(
                label: isLastPage ? widget.doneLabel : widget.nextLabel,
                isExpanded: true,
                onPressed: isLastPage ? widget.onDone : _goNext,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
