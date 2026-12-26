import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_onboarding.dart';

Widget _buildPreviewVisual(BuildContext context, IconData icon) => DecoratedBox(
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

@KitPreview(group: 'KitOnboarding', name: 'mặc định', size: Size(360, 640))
Widget kitOnboardingDefault() => Builder(
  builder: (context) => SizedBox(
    width: 360,
    height: 640,
    child: KitOnboarding(
      nextLabel: 'Tiếp tục',
      doneLabel: 'Bắt đầu',
      skipLabel: 'Bỏ qua',
      onSkip: () {},
      onDone: () {},
      pageIndicatorSemanticsBuilder: (current, total) =>
          'Trang $current trên $total',
      slides: [
        KitOnboardingSlide(
          visual: _buildPreviewVisual(context, Icons.bolt_outlined),
          title: 'Nhanh chóng và gọn nhẹ',
          description: 'Các thành phần giao diện đồng bộ theo Material 3.',
        ),
        KitOnboardingSlide(
          visual: _buildPreviewVisual(context, Icons.palette_outlined),
          title: 'Tự động theo theme',
          description: 'Hỗ trợ đầy đủ chế độ sáng, tối và giảm chuyển động.',
        ),
        KitOnboardingSlide(
          visual: _buildPreviewVisual(context, Icons.check_circle_outline),
          title: 'Sẵn sàng sử dụng',
          description: 'Khởi tạo ứng dụng mới chỉ trong vài phút.',
        ),
      ],
    ),
  ),
);

@KitPreview(group: 'KitOnboarding', name: 'một trang', size: Size(360, 640))
Widget kitOnboardingSingleSlide() => Builder(
  builder: (context) => SizedBox(
    width: 360,
    height: 640,
    child: KitOnboarding(
      nextLabel: 'Tiếp tục',
      doneLabel: 'Bắt đầu ngay',
      skipLabel: 'Bỏ qua',
      onSkip: () {},
      onDone: () {},
      slides: [
        KitOnboardingSlide(
          visual: _buildPreviewVisual(context, Icons.rocket_launch_outlined),
          title: 'Chào mừng',
          description: 'Mọi thứ đã được chuẩn bị sẵn sàng cho bạn.',
        ),
      ],
    ),
  ),
);

@KitPreview(
  group: 'KitOnboarding',
  name: 'chữ 2.0',
  size: Size(320, 568),
  textScaleFactor: 2,
)
Widget kitOnboardingLargeText() => Builder(
  builder: (context) => SizedBox(
    width: 320,
    height: 568,
    child: KitOnboarding(
      nextLabel: 'Tiếp tục',
      doneLabel: 'Hoàn tất',
      skipLabel: 'Bỏ qua',
      onSkip: () {},
      onDone: () {},
      slides: [
        KitOnboardingSlide(
          visual: _buildPreviewVisual(context, Icons.accessibility_new),
          title: 'Hỗ trợ cỡ chữ lớn',
          description:
              'Nội dung tự động cuộn mượt mà ngay cả trên màn hình nhỏ.',
        ),
        KitOnboardingSlide(
          visual: _buildPreviewVisual(context, Icons.done_all),
          title: 'Hoàn thành thiết lập',
          description: 'Bạn có thể bắt đầu trải nghiệm ngay bây giờ.',
        ),
      ],
    ),
  ),
);
