import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

/// Trang xem thử các trạng thái của [KitRating].
class KitRatingPage extends StatefulWidget {
  const KitRatingPage({super.key});

  @override
  State<KitRatingPage> createState() => _KitRatingPageState();
}

class _KitRatingPageState extends State<KitRatingPage> {
  int _rating = 3;
  int _tenScaleRating = 7;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return GalleryScaffold(
      title: 'KitRating',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Chọn đánh giá', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitRating(
            value: _rating.toDouble(),
            semanticsLabel: 'Đánh giá $_rating trên 5 sao',
            onChanged: (value) => setState(() => _rating = value),
          ),
          SizedBox(height: spacing.xs),
          Text('Điểm đã chọn: $_rating / 5'),
          SizedBox(height: spacing.lg),
          Text('Chỉ đọc', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          const KitRating(
            value: 4.5,
            semanticsLabel: 'Đánh giá 4.5 trên 5 sao',
          ),
          SizedBox(height: spacing.sm),
          const KitRating(value: 0, semanticsLabel: 'Chưa có đánh giá'),
          SizedBox(height: spacing.lg),
          Text('Thang 10 sao', style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitRating(
            value: _tenScaleRating.toDouble(),
            maxRating: 10,
            semanticsLabel: 'Đánh giá $_tenScaleRating trên 10 sao',
            onChanged: (value) => setState(() => _tenScaleRating = value),
          ),
        ],
      ),
    );
  }
}
