import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử các trạng thái và nội dung tùy biến của [KitTimeline].
class KitTimelinePage extends StatelessWidget {
  const KitTimelinePage({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitTimeline',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Đủ 4 trạng thái', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          Card(
            child: KitTimeline(
              padding: EdgeInsets.all(spacing.md),
              items: const [
                KitTimelineItem(
                  title: 'Đã tiếp nhận đơn',
                  subtitle: 'Hệ thống đã ghi nhận yêu cầu của bạn.',
                  timestamp: '08:30',
                  status: KitTimelineStatus.completed,
                ),
                KitTimelineItem(
                  title: 'Đang kiểm tra hàng',
                  subtitle: 'Nhân viên kho đang đóng gói sản phẩm.',
                  timestamp: '09:45',
                  status: KitTimelineStatus.active,
                ),
                KitTimelineItem(
                  title: 'Sự cố vận chuyển',
                  subtitle: 'Cần xác nhận lại địa chỉ giao hàng.',
                  timestamp: '10:15',
                  status: KitTimelineStatus.error,
                ),
                KitTimelineItem(
                  title: 'Giao hàng thành công',
                  subtitle: 'Dự kiến trong ngày hôm nay.',
                  status: KitTimelineStatus.upcoming,
                ),
              ],
            ),
          ),
          SizedBox(height: spacing.lg),
          Text(
            'Biểu tượng và nội dung tùy biến',
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: spacing.sm),
          Card(
            child: KitTimeline(
              padding: EdgeInsets.all(spacing.md),
              items: [
                KitTimelineItem(
                  title: 'Thanh toán thành công',
                  timestamp: 'Hôm qua',
                  leading: const Icon(Icons.payments_outlined),
                  status: KitTimelineStatus.completed,
                  content: Text(
                    'Mã giao dịch: TXN-2026-8891',
                    style: context.textTheme.bodySmall,
                  ),
                ),
                KitTimelineItem(
                  title: 'Đang giao cho đơn vị vận chuyển',
                  timestamp: 'Hôm nay',
                  leading: const Icon(Icons.local_shipping_outlined),
                  status: KitTimelineStatus.active,
                  content: OutlinedButton(
                    onPressed: () {},
                    child: const Text('Xem chi tiết hành trình'),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: spacing.lg),
          Text('Trạng thái rỗng', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          const Card(
            child: KitTimeline(
              items: [],
              emptyWidget: KitEmptyState(
                icon: Icons.timeline_outlined,
                title: 'Chưa có lịch sử hoạt động',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
