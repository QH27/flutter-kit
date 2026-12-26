import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import 'kit_rating.dart';

@KitPreview(group: 'KitRating', name: 'chọn điểm')
Widget kitRatingInteractive() => KitRating(
  value: 4,
  semanticsLabel: 'Đánh giá 4 trên 5 sao',
  onChanged: (_) {},
);

@KitPreview(group: 'KitRating', name: 'chỉ đọc nửa sao')
Widget kitRatingReadOnlyHalf() =>
    const KitRating(value: 3.5, semanticsLabel: 'Đánh giá 3.5 trên 5 sao');

@KitPreview(group: 'KitRating', name: '0 sao')
Widget kitRatingZero() =>
    const KitRating(value: 0, semanticsLabel: 'Chưa có đánh giá');

@KitPreview(group: 'KitRating', name: 'chữ 2.0', textScaleFactor: 2)
Widget kitRatingLargeText() => KitRating(
  value: 4,
  semanticsLabel: 'Đánh giá 4 trên 5 sao',
  onChanged: (_) {},
);
