import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../pump_app.dart';

void main() {
  Future<void> openPage(WidgetTester tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('KitTheme'));
    await tester.pumpAndSettle();
  }

  Future<void> scrollToPlay(WidgetTester tester) async {
    await tester.scrollUntilVisible(find.text('Chạy'), 200);
    await tester.pumpAndSettle();
  }

  List<double> dotPositions(WidgetTester tester) => [
    for (final dot in find.byIcon(Icons.circle).evaluate())
      tester.getCenter(find.byWidget(dot.widget)).dx,
  ];

  testWidgets('chấm tròn chạy hết đúng thời lượng của token', (tester) async {
    await openPage(tester);
    await scrollToPlay(tester);
    expect(find.text('fast 150 ms'), findsOneWidget);
    expect(find.text('normal 300 ms'), findsOneWidget);
    expect(find.text('slow 500 ms'), findsOneWidget);
    final start = dotPositions(tester);

    await tester.tap(find.text('Chạy'));
    await tester.pump();
    expect(dotPositions(tester), start);

    await tester.pump(const Duration(milliseconds: 150));
    final [fast, normal, slow] = dotPositions(tester);
    await tester.pumpAndSettle();
    final [fastEnd, normalEnd, slowEnd] = dotPositions(tester);

    expect(fast, fastEnd);
    expect(normal, lessThan(normalEnd));
    expect(slow, lessThan(normal));
    expect(slowEnd, fastEnd);
  });

  testWidgets('giảm chuyển động thì chấm tròn nhảy thẳng tới đích', (
    tester,
  ) async {
    await openPage(tester);
    await tester.tap(find.text('Giảm chuyển động'));
    await scrollToPlay(tester);
    expect(find.text('fast 0 ms'), findsOneWidget);
    expect(find.text('normal 0 ms'), findsOneWidget);
    expect(find.text('slow 0 ms'), findsOneWidget);
    final start = dotPositions(tester);

    await tester.tap(find.text('Chạy'));
    await tester.pump();
    final afterOneFrame = dotPositions(tester);
    await tester.pumpAndSettle();

    expect(afterOneFrame, isNot(start));
    expect(dotPositions(tester), afterOneFrame);
  });

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn ở phần nào', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await openPage(tester);
    await tester.tap(find.text('2.0'));
    await tester.pumpAndSettle();

    for (final title in [
      'Màu',
      'Kiểu chữ',
      'Khoảng cách',
      'Bo góc',
      'Thời lượng',
      'Chạy',
    ]) {
      await tester.scrollUntilVisible(find.text(title), 100);
    }
  });
}
