import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import 'kit_error_state.dart';

@KitPreview(group: 'KitErrorState', name: 'mặc định')
Widget kitErrorStateDefault() => KitErrorState(
  title: 'Không thể tải dữ liệu',
  description: 'Đã xảy ra sự cố kết nối. Vui lòng thử lại.',
  retryLabel: 'Thử lại',
  onRetry: () {},
);

@KitPreview(group: 'KitErrorState', name: 'đang thử lại')
Widget kitErrorStateRetrying() => KitErrorState(
  title: 'Không thể tải dữ liệu',
  description: 'Đang kết nối lại với máy chủ.',
  retryLabel: 'Thử lại',
  isRetrying: true,
  onRetry: () {},
);

@KitPreview(group: 'KitErrorState', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitErrorStateLargeText() => KitErrorState(
  title: 'Không thể tải dữ liệu',
  description: 'Đã xảy ra sự cố kết nối. Vui lòng thử lại sau.',
  retryLabel: 'Thử lại',
  onRetry: () {},
);
