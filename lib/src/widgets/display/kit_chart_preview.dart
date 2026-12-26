import 'package:material_ui/material_ui.dart';

import '../../theme/kit_preview.dart';
import '../../theme/theme_context.dart';
import 'kit_chart.dart';

const _monthlyPoints = [
  KitChartPoint(label: 'T1', value: 18),
  KitChartPoint(label: 'T2', value: 32),
  KitChartPoint(label: 'T3', value: 24),
  KitChartPoint(label: 'T4', value: 46),
  KitChartPoint(label: 'T5', value: 38),
  KitChartPoint(label: 'T6', value: 54),
];

@KitPreview(group: 'KitChart', name: 'đường', size: Size(360, 240))
Widget kitChartLine() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitChart(
      points: _monthlyPoints,
      semanticsLabel: 'Biểu đồ đường doanh thu 6 tháng',
    ),
  ),
);

@KitPreview(group: 'KitChart', name: 'cột', size: Size(360, 240))
Widget kitChartBar() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitChart(
      points: _monthlyPoints,
      type: KitChartType.bar,
      showValues: true,
      semanticsLabel: 'Biểu đồ cột doanh thu 6 tháng',
    ),
  ),
);

@KitPreview(group: 'KitChart', name: 'giá trị âm', size: Size(360, 240))
Widget kitChartNegative() => Builder(
  builder: (context) {
    final success = context.colors.success;
    final error = context.colorScheme.error;
    return Padding(
      padding: EdgeInsets.all(context.spacing.md),
      child: KitChart(
        type: KitChartType.bar,
        showValues: true,
        points: [
          KitChartPoint(label: 'Q1', value: 25, color: success),
          KitChartPoint(label: 'Q2', value: -15, color: error),
          const KitChartPoint(label: 'Q3', value: 0),
          KitChartPoint(label: 'Q4', value: 40, color: success),
        ],
        semanticsLabel: 'Biểu đồ cột tăng giảm theo quý',
      ),
    );
  },
);

@KitPreview(group: 'KitChart', name: 'một điểm', size: Size(360, 240))
Widget kitChartSinglePoint() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitChart(
      points: [KitChartPoint(label: 'Hôm nay', value: 42)],
      showValues: true,
      semanticsLabel: 'Biểu đồ có một điểm dữ liệu',
    ),
  ),
);

@KitPreview(group: 'KitChart', name: 'rỗng', size: Size(360, 240))
Widget kitChartEmpty() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitChart(
      points: [],
      emptyWidget: Text('Chưa có dữ liệu biểu đồ'),
    ),
  ),
);

@KitPreview(
  group: 'KitChart',
  name: 'chữ 2.0',
  size: Size(320, 260),
  textScaleFactor: 2,
)
Widget kitChartLargeText() => Builder(
  builder: (context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: const KitChart(
      points: _monthlyPoints,
      showValues: true,
      semanticsLabel: 'Biểu đồ đường khi phóng to chữ 2.0',
    ),
  ),
);
