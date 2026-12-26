import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_timeline.dart';

@KitPreview(group: 'KitTimeline', name: 'đủ trạng thái')
Widget kitTimelineAllStatuses() => Builder(
  builder: (context) => KitTimeline(
    padding: EdgeInsets.all(context.spacing.md),
    items: const [
      KitTimelineItem(
        title: 'Đã xác nhận đơn',
        subtitle: 'Hệ thống đã tiếp nhận đơn hàng của bạn.',
        timestamp: '09:00',
        status: KitTimelineStatus.completed,
      ),
      KitTimelineItem(
        title: 'Đang giao hàng',
        subtitle: 'Tài xế đang trên đường giao đến địa chỉ nhận.',
        timestamp: '10:30',
        status: KitTimelineStatus.active,
      ),
      KitTimelineItem(
        title: 'Giao không thành công',
        subtitle: 'Không liên lạc được với người nhận.',
        timestamp: '11:15',
        status: KitTimelineStatus.error,
      ),
      KitTimelineItem(
        title: 'Hoàn tất',
        subtitle: 'Chờ xác nhận giao hàng thành công.',
        status: KitTimelineStatus.upcoming,
      ),
    ],
  ),
);

@KitPreview(group: 'KitTimeline', name: 'tùy biến nội dung')
Widget kitTimelineCustom() => Builder(
  builder: (context) => KitTimeline(
    padding: EdgeInsets.all(context.spacing.md),
    items: [
      KitTimelineItem(
        title: 'Đóng gói tại kho',
        timestamp: 'Hôm qua',
        leading: const Icon(Icons.inventory_2_outlined),
        status: KitTimelineStatus.completed,
        content: Text(
          'Mã vận đơn: VN-2026-001',
          style: context.textTheme.bodySmall,
        ),
      ),
      const KitTimelineItem(
        title: 'Trung chuyển',
        leading: Icon(Icons.local_shipping_outlined),
        status: KitTimelineStatus.active,
      ),
    ],
  ),
);

@KitPreview(group: 'KitTimeline', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitTimelineLargeText() => Builder(
  builder: (context) => KitTimeline(
    padding: EdgeInsets.all(context.spacing.md),
    items: const [
      KitTimelineItem(
        title: 'Xác nhận thanh toán trực tuyến',
        subtitle: 'Đã trừ tiền qua ví điện tử liên kết.',
        timestamp: '14:20',
        status: KitTimelineStatus.completed,
      ),
      KitTimelineItem(
        title: 'Đang chuẩn bị hàng hóa',
        timestamp: '15:00',
        status: KitTimelineStatus.active,
      ),
    ],
  ),
);
