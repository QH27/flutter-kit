import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import 'kit_offline_banner.dart';

@KitPreview(group: 'KitOfflineBanner', name: 'có hành động')
Widget kitOfflineBannerWithAction() => KitOfflineBanner(
  isOffline: true,
  message: 'Không có kết nối mạng',
  actionLabel: 'Thử lại',
  onAction: () {},
);

@KitPreview(group: 'KitOfflineBanner', name: 'đơn giản')
Widget kitOfflineBannerSimple() => const KitOfflineBanner(
  isOffline: true,
  message: 'Đang ngoại tuyến, thay đổi sẽ được đồng bộ sau.',
);

@KitPreview(group: 'KitOfflineBanner', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitOfflineBannerLargeText() => KitOfflineBanner(
  isOffline: true,
  message: 'Không có kết nối mạng',
  actionLabel: 'Thử lại',
  onAction: () {},
);
