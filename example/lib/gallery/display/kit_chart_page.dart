import 'package:flutter_kit/flutter_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../gallery_scaffold.dart';

const _revenuePoints = [
  KitChartPoint(label: 'T1', value: 18),
  KitChartPoint(label: 'T2', value: 32),
  KitChartPoint(label: 'T3', value: 24),
  KitChartPoint(label: 'T4', value: 46),
  KitChartPoint(label: 'T5', value: 38),
  KitChartPoint(label: 'T6', value: 54),
];

const _singlePoints = [KitChartPoint(label: 'Hôm nay', value: 42)];

const _zeroPoints = [
  KitChartPoint(label: 'T2', value: 0),
  KitChartPoint(label: 'T3', value: 0),
  KitChartPoint(label: 'T4', value: 0),
  KitChartPoint(label: 'T5', value: 0),
];

const _manyPoints = [
  KitChartPoint(label: '1', value: 12),
  KitChartPoint(label: '2', value: 19),
  KitChartPoint(label: '3', value: 15),
  KitChartPoint(label: '4', value: 28),
  KitChartPoint(label: '5', value: 22),
  KitChartPoint(label: '6', value: 35),
  KitChartPoint(label: '7', value: 31),
  KitChartPoint(label: '8', value: 40),
  KitChartPoint(label: '9', value: 27),
  KitChartPoint(label: '10', value: 44),
  KitChartPoint(label: '11', value: 39),
  KitChartPoint(label: '12', value: 52),
  KitChartPoint(label: '13', value: 48),
  KitChartPoint(label: '14', value: 60),
];

/// Trang xem thử biểu đồ đường và cột của [KitChart] ở mọi trạng thái.
class KitChartPage extends StatefulWidget {
  const KitChartPage({super.key});

  @override
  State<KitChartPage> createState() => _KitChartPageState();
}

class _KitChartPageState extends State<KitChartPage> {
  KitChartType _type = KitChartType.line;
  bool _showGrid = true;
  bool _showLabels = true;
  bool _showValues = false;
  bool _fillArea = true;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final textTheme = context.textTheme;
    final success = context.colors.success;
    final error = context.colorScheme.error;

    return GalleryScaffold(
      title: 'KitChart',
      body: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Text('Biểu đồ tương tác', style: textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          SegmentedButton<KitChartType>(
            segments: const [
              ButtonSegment(value: KitChartType.line, label: Text('Đường')),
              ButtonSegment(value: KitChartType.bar, label: Text('Cột')),
            ],
            selected: {_type},
            onSelectionChanged: (selected) =>
                setState(() => _type = selected.single),
          ),
          SizedBox(height: spacing.md),
          KitChart(
            points: _revenuePoints,
            type: _type,
            showGrid: _showGrid,
            showLabels: _showLabels,
            showValues: _showValues,
            fillArea: _fillArea,
            formatAxisValue: (value) => '${value.round()}tr',
            formatValue: (value) => '${value.round()}',
            semanticsLabel: 'Biểu đồ doanh thu 6 tháng',
          ),
          SizedBox(height: spacing.sm),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Hiện lưới ngang'),
            value: _showGrid,
            onChanged: (value) => setState(() => _showGrid = value),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Hiện nhãn trục'),
            value: _showLabels,
            onChanged: (value) => setState(() => _showLabels = value),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Hiện giá trị tại điểm'),
            value: _showValues,
            onChanged: (value) => setState(() => _showValues = value),
          ),
          if (_type == KitChartType.line)
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Tô vùng dưới đường'),
              value: _fillArea,
              onChanged: (value) => setState(() => _fillArea = value),
            ),
          SizedBox(height: spacing.lg),
          Text('Giá trị âm và dương', style: textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitChart(
            type: _type,
            showValues: true,
            points: [
              KitChartPoint(label: 'Q1', value: 25, color: success),
              KitChartPoint(label: 'Q2', value: -15, color: error),
              const KitChartPoint(label: 'Q3', value: 0),
              KitChartPoint(label: 'Q4', value: 40, color: success),
            ],
            semanticsLabel: 'Biểu đồ chênh lệch âm dương theo quý',
          ),
          SizedBox(height: spacing.lg),
          Text('Một điểm dữ liệu', style: textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitChart(
            type: _type,
            points: _singlePoints,
            showValues: true,
            semanticsLabel: 'Biểu đồ có một điểm dữ liệu',
          ),
          SizedBox(height: spacing.lg),
          Text('Toàn số 0', style: textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitChart(
            type: _type,
            points: _zeroPoints,
            semanticsLabel: 'Biểu đồ toàn giá trị không',
          ),
          SizedBox(height: spacing.lg),
          Text('Nhiều điểm (14 ngày)', style: textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          KitChart(
            type: _type,
            points: _manyPoints,
            semanticsLabel: 'Biểu đồ 14 ngày gần nhất',
          ),
          SizedBox(height: spacing.lg),
          Text('Dữ liệu rỗng', style: textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          const KitChart(
            points: [],
            emptyWidget: KitEmptyState(
              icon: Icons.bar_chart_outlined,
              title: 'Chưa có dữ liệu',
              description: 'Dữ liệu biểu đồ sẽ xuất hiện tại đây.',
            ),
            semanticsLabel: 'Biểu đồ không có dữ liệu',
          ),
        ],
      ),
    );
  }
}
