import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const samplePoints = [
    KitChartPoint(label: 'T1', value: 18),
    KitChartPoint(label: 'T2', value: 32),
    KitChartPoint(label: 'T3', value: 24),
    KitChartPoint(label: 'T4', value: 46),
  ];

  const mixedPoints = [
    KitChartPoint(label: 'Q1', value: -15),
    KitChartPoint(label: 'Q2', value: 0),
    KitChartPoint(label: 'Q3', value: 25),
    KitChartPoint(label: 'Q4', value: -5),
  ];

  const allNegativePoints = [
    KitChartPoint(label: 'A', value: -20),
    KitChartPoint(label: 'B', value: -10),
  ];

  const allZeroPoints = [
    KitChartPoint(label: 'A', value: 0),
    KitChartPoint(label: 'B', value: 0),
    KitChartPoint(label: 'C', value: 0),
    KitChartPoint(label: 'D', value: 0),
  ];

  const singlePoint = [KitChartPoint(label: 'T1', value: 42)];

  final manyPoints = [
    for (var i = 1; i <= 15; i++)
      KitChartPoint(label: 'N$i', value: (i * 7 % 45).toDouble()),
  ];

  Widget buildHarness(
    Widget child, {
    ThemeData? theme,
    double textScale = 1.0,
  }) {
    return MaterialApp(
      theme: theme ?? KitTheme.light(),
      home: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
        child: Scaffold(body: Center(child: child)),
      ),
    );
  }

  group('KitChartScale', () {
    test('trả khoảng [0, 1] khi rỗng hoặc toàn số 0', () {
      final emptyScale = KitChartScale.compute(const []);
      expect(emptyScale.minValue, 0);
      expect(emptyScale.maxValue, 1);
      expect(emptyScale.ticks.first, 0);
      expect(emptyScale.ticks.last, 1);
      expect(emptyScale.normalize(0), 0);

      final zeroScale = KitChartScale.compute(const [0, 0, 0]);
      expect(zeroScale.minValue, 0);
      expect(zeroScale.maxValue, 1);
      expect(zeroScale.range, 1);
      expect(zeroScale.normalize(0).isNaN, isFalse);
    });

    test('xử lý một điểm, giá trị âm và hỗn hợp', () {
      final singleScale = KitChartScale.compute(const [42]);
      expect(singleScale.minValue, 0);
      expect(singleScale.maxValue, greaterThanOrEqualTo(42));
      expect(singleScale.normalize(42), inInclusiveRange(0, 1));

      final mixedScale = KitChartScale.compute(const [-15, 0, 25, -5]);
      expect(mixedScale.minValue, lessThanOrEqualTo(-15));
      expect(mixedScale.maxValue, greaterThanOrEqualTo(25));
      expect(mixedScale.ticks.any((tick) => tick == 0), isTrue);

      final negativeScale = KitChartScale.compute(const [-20, -10]);
      expect(negativeScale.minValue, lessThanOrEqualTo(-20));
      expect(negativeScale.maxValue, 0);
    });

    test('kiểm tra đầu vào không hợp lệ', () {
      expect(
        () => KitChartScale.compute(const [1], gridLines: 0),
        throwsAssertionError,
      );
      expect(
        () => KitChartScale.compute(const [double.nan]),
        throwsAssertionError,
      );
      expect(
        () => KitChartScale.compute(const [double.infinity]),
        throwsAssertionError,
      );
    });
  });

  test('KitChartPoint so sánh giá trị chính xác', () {
    const p1 = KitChartPoint(label: 'T1', value: 10);
    const p2 = KitChartPoint(label: 'T1', value: 10);
    const p3 = KitChartPoint(label: 'T1', value: 20);
    expect(p1, equals(p2));
    expect(p1.hashCode, p2.hashCode);
    expect(p1, isNot(equals(p3)));
  });

  testWidgets('vẽ biểu đồ đường và cột với đầy đủ tùy chọn', (tester) async {
    String formatValue(double value) => '${value.round()} đ';
    String formatAxis(double value) => '${value.round()}k';

    for (final type in KitChartType.values) {
      await tester.pumpWidget(
        buildHarness(
          Padding(
            padding: const EdgeInsets.all(16),
            child: KitChart(
              points: samplePoints,
              type: type,
              showGrid: true,
              showLabels: true,
              showValues: true,
              fillArea: type == KitChartType.line,
              formatValue: formatValue,
              formatAxisValue: formatAxis,
              semanticsLabel: 'Biểu đồ doanh thu',
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.bySemanticsLabel('Biểu đồ doanh thu'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(KitChart),
          matching: find.byType(CustomPaint),
        ),
        findsOneWidget,
      );
    }
  });

  testWidgets('points rỗng hiển thị emptyWidget hoặc thu gọn', (tester) async {
    await tester.pumpWidget(
      buildHarness(
        const KitChart(points: [], emptyWidget: Text('Không có dữ liệu')),
      ),
    );

    expect(find.text('Không có dữ liệu'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(KitChart),
        matching: find.byType(CustomPaint),
      ),
      findsNothing,
    );

    await tester.pumpWidget(buildHarness(const KitChart(points: [])));
    expect(tester.getSize(find.byType(KitChart)), Size.zero);
    expect(tester.takeException(), isNull);
  });

  for (final type in KitChartType.values) {
    testWidgets(
      'chế độ ${type.name}: một điểm, toàn 0, âm và hỗn hợp không lỗi',
      (tester) async {
        for (final dataset in [
          singlePoint,
          allZeroPoints,
          mixedPoints,
          allNegativePoints,
        ]) {
          await tester.pumpWidget(
            buildHarness(
              Padding(
                padding: const EdgeInsets.all(16),
                child: KitChart(
                  points: dataset,
                  type: type,
                  showValues: true,
                  showGrid: true,
                  showLabels: true,
                ),
              ),
            ),
          );
          expect(tester.takeException(), isNull);
        }
      },
    );
  }

  testWidgets('kiểm tra shouldRepaint khi giữ nguyên hoặc đổi cấu hình', (
    tester,
  ) async {
    CustomPainter? currentPainter() {
      final finder = find.descendant(
        of: find.byType(KitChart),
        matching: find.byType(CustomPaint),
      );
      return tester.widget<CustomPaint>(finder).painter;
    }

    await tester.pumpWidget(buildHarness(const KitChart(points: samplePoints)));
    final initial = currentPainter();
    expect(initial, isNotNull);

    await tester.pumpWidget(
      buildHarness(
        const KitChart(
          points: [
            KitChartPoint(label: 'T1', value: 18),
            KitChartPoint(label: 'T2', value: 32),
            KitChartPoint(label: 'T3', value: 24),
            KitChartPoint(label: 'T4', value: 46),
          ],
        ),
      ),
    );
    final sameConfig = currentPainter();
    if ((initial, sameConfig) case (final a?, final b?)) {
      expect(b.shouldRepaint(a), isFalse);
    }

    await tester.pumpWidget(
      buildHarness(
        const KitChart(points: samplePoints, type: KitChartType.bar),
      ),
    );
    final changedType = currentPainter();
    if ((initial, changedType) case (final a?, final b?)) {
      expect(b.shouldRepaint(a), isTrue);
    }

    await tester.pumpWidget(buildHarness(const KitChart(points: mixedPoints)));
    final changedPoints = currentPainter();
    if ((initial, changedPoints) case (final a?, final b?)) {
      expect(b.shouldRepaint(a), isTrue);
    }

    await tester.pumpWidget(
      buildHarness(
        const KitChart(points: samplePoints),
        theme: KitTheme.dark(),
      ),
    );
    await tester.pumpAndSettle();
    final changedTheme = currentPainter();
    if ((initial, changedTheme) case (final a?, final b?)) {
      expect(b.shouldRepaint(a), isTrue);
    }
  });

  test('yêu cầu height > 0 và gridLines >= 1', () {
    expect(
      () => KitChart(points: samplePoints, height: 0),
      throwsAssertionError,
    );
    expect(
      () => KitChart(points: samplePoints, gridLines: 0),
      throwsAssertionError,
    );
  });

  testWidgets('báo assertion error khi dữ liệu có NaN hoặc vô cực', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        const KitChart(
          points: [KitChartPoint(label: 'Lỗi', value: double.nan)],
        ),
      ),
    );
    expect(tester.takeException(), isA<AssertionError>());
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          const Padding(
            padding: EdgeInsets.all(16),
            child: KitChart(
              points: mixedPoints,
              type: KitChartType.bar,
              showValues: true,
            ),
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitChart));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(tester.takeException(), isNull);
    });
  }

  for (final type in KitChartType.values) {
    testWidgets(
      'màn hình 320 × 568, chữ 2.0, 15 điểm (${type.name}): không tràn',
      (tester) async {
        tester.view
          ..physicalSize = const Size(320, 568)
          ..devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          buildHarness(
            Padding(
              padding: const EdgeInsets.all(16),
              child: KitChart(
                points: manyPoints,
                type: type,
                showValues: true,
                showGrid: true,
                showLabels: true,
              ),
            ),
            textScale: 2.0,
          ),
        );

        expect(tester.takeException(), isNull);
      },
    );
  }
}
