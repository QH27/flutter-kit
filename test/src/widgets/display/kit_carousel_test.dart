import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget buildHarness(
    Widget child, {
    ThemeData? theme,
    double textScale = 1.0,
    bool disableAnimations = false,
    bool reduceMotion = false,
  }) {
    return MaterialApp(
      theme: theme ?? KitTheme.light(),
      home: MediaQuery(
        data: MediaQueryData(
          textScaler: TextScaler.linear(textScale),
          disableAnimations: disableAnimations,
          reduceMotion: reduceMotion,
        ),
        child: Scaffold(body: Center(child: child)),
      ),
    );
  }

  List<Widget> buildSlides(int count) => [
    for (var i = 0; i < count; i++) Center(child: Text('Mục $i')),
  ];

  testWidgets('trả về SizedBox.shrink khi children rỗng', (tester) async {
    await tester.pumpWidget(
      buildHarness(
        const KitCarousel(height: 160, itemExtent: 200, children: []),
      ),
    );

    expect(find.byType(CarouselView), findsNothing);
    expect(tester.getSize(find.byType(KitCarousel)), Size.zero);
  });

  testWidgets('hỗ trợ chế độ itemExtent, onTap và showIndicator', (
    tester,
  ) async {
    int? tappedIndex;
    int? changedIndex;

    await tester.pumpWidget(
      buildHarness(
        SizedBox(
          width: 300,
          child: KitCarousel(
            height: 160,
            itemExtent: 220,
            showIndicator: true,
            indicatorSemanticsBuilder: (current, total) =>
                'Mục ${current + 1} trên $total',
            onTap: (index) => tappedIndex = index,
            onIndexChanged: (index) => changedIndex = index,
            children: buildSlides(3),
          ),
        ),
      ),
    );

    expect(find.byType(CarouselView), findsOneWidget);
    expect(find.byType(AnimatedContainer), findsNWidgets(3));
    expect(find.bySemanticsLabel('Mục 1 trên 3'), findsOneWidget);

    await tester.tap(find.text('Mục 0'));
    expect(tappedIndex, 0);

    await tester.drag(find.byType(CarouselView), const Offset(-250, 0));
    await tester.pumpAndSettle();
    expect(changedIndex, isNotNull);
    expect(changedIndex, greaterThan(0));
  });

  testWidgets('hỗ trợ chế độ flexWeights với CarouselView.weighted', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        SizedBox(
          width: 360,
          child: KitCarousel(
            height: 160,
            flexWeights: const [3, 2, 1],
            children: buildSlides(4),
          ),
        ),
      ),
    );

    final view = tester.widget<CarouselView>(find.byType(CarouselView));
    expect(view.flexWeights, const [3, 2, 1]);
    expect(view.itemExtent, isNull);
  });

  test('assert khi height, itemExtent hoặc flexWeights không hợp lệ', () {
    expect(
      () => KitCarousel(height: 0, itemExtent: 100, children: const []),
      throwsAssertionError,
    );
    expect(
      () => KitCarousel(height: 120, children: const []),
      throwsAssertionError,
    );
    expect(
      () => KitCarousel(
        height: 120,
        itemExtent: 100,
        flexWeights: const [2, 1],
        children: const [],
      ),
      throwsAssertionError,
    );
    expect(
      () => KitCarousel(height: 120, itemExtent: 0, children: const []),
      throwsAssertionError,
    );
    expect(
      () => KitCarousel(height: 120, flexWeights: const [], children: const []),
      throwsAssertionError,
    );
  });

  for (final (platform, disableAnimations, reduceMotion) in const [
    ('Android (disableAnimations)', true, false),
    ('iOS (reduceMotion)', false, true),
  ]) {
    testWidgets('$platform đặt thời lượng indicator về Duration.zero', (
      tester,
    ) async {
      final controller = CarouselController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        buildHarness(
          SizedBox(
            width: 300,
            child: KitCarousel(
              height: 160,
              itemExtent: 200,
              controller: controller,
              showIndicator: true,
              children: buildSlides(3),
            ),
          ),
          disableAnimations: disableAnimations,
          reduceMotion: reduceMotion,
        ),
      );

      final dotsBefore = tester
          .widgetList<AnimatedContainer>(find.byType(AnimatedContainer))
          .toList();
      for (final dot in dotsBefore) {
        expect(dot.duration, Duration.zero);
      }

      controller.jumpTo(220);
      await tester.pump();

      final context = tester.element(find.byType(KitCarousel));
      expect(
        tester.getSize(find.byType(AnimatedContainer).at(1)).width,
        context.spacing.lg,
      );
    });
  }

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          SizedBox(
            width: 320,
            child: KitCarousel(
              height: 150,
              itemExtent: 200,
              showIndicator: true,
              children: buildSlides(2),
            ),
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitCarousel));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Mục 0'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        SizedBox(
          width: 320,
          child: KitCarousel(
            height: 180,
            itemExtent: 200,
            showIndicator: true,
            children: buildSlides(12),
          ),
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
