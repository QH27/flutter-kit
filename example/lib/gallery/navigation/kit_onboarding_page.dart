import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử luồng giới thiệu [KitOnboarding].
class KitOnboardingPage extends StatefulWidget {
  const KitOnboardingPage({super.key});

  @override
  State<KitOnboardingPage> createState() => _KitOnboardingPageState();
}

class _KitOnboardingPageState extends State<KitOnboardingPage> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _resetSlides() {
    if (!mounted) return;
    if (context.reduceMotion || context.durations.normal == Duration.zero) {
      _controller.jumpToPage(0);
    } else {
      _controller.animateToPage(
        0,
        duration: context.durations.normal,
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: SnackBarAction(label: 'Xem lại', onPressed: _resetSlides),
        ),
      );
  }

  Widget _buildVisual(BuildContext context, IconData icon) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        shape: BoxShape.circle,
      ),
      child: Padding(
        padding: EdgeInsets.all(context.spacing.lg),
        child: Icon(
          icon,
          size: context.spacing.xl,
          color: context.colorScheme.onPrimaryContainer,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GalleryScaffold(
      title: 'KitOnboarding',
      body: KitOnboarding(
        controller: _controller,
        nextLabel: 'Tiếp tục',
        doneLabel: 'Bắt đầu',
        skipLabel: 'Bỏ qua',
        onSkip: () => _showMessage(context, 'Đã chọn bỏ qua'),
        onDone: () => _showMessage(context, 'Đã hoàn thành giới thiệu'),
        pageIndicatorSemanticsBuilder: (current, total) =>
            'Trang $current trên $total',
        slides: [
          KitOnboardingSlide(
            visual: _buildVisual(context, Icons.bolt_outlined),
            title: 'Khởi đầu nhanh chóng',
            description: 'Xây dựng giao diện nhất quán với bộ widget sẵn có.',
          ),
          KitOnboardingSlide(
            visual: _buildVisual(context, Icons.palette_outlined),
            title: 'Tự động thích ứng theme',
            description: 'Hỗ trợ đầy đủ chế độ sáng, tối và phóng to chữ.',
          ),
          KitOnboardingSlide(
            visual: _buildVisual(context, Icons.check_circle_outline),
            title: 'Sẵn sàng trải nghiệm',
            description: 'Nhấn Bắt đầu để đi vào màn hình chính.',
          ),
        ],
      ),
    );
  }
}
