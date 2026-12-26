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
        child: Scaffold(body: child),
      ),
    );
  }

  List<KitOnboardingSlide> buildSlides({int count = 3}) => [
    for (var i = 1; i <= count; i++)
      KitOnboardingSlide(
        visual: Icon(Icons.star, key: ValueKey('visual_$i')),
        title: 'Tiêu đề $i',
        description: 'Mô tả trang $i',
      ),
  ];

  testWidgets('vuốt ngang và bấm Tiếp để đi qua các trang tới Hoàn tất', (
    tester,
  ) async {
    final visitedPages = <int>[];
    var doneCount = 0;

    await tester.pumpWidget(
      buildHarness(
        KitOnboarding(
          slides: buildSlides(),
          nextLabel: 'Tiếp tục',
          doneLabel: 'Bắt đầu',
          skipLabel: 'Bỏ qua',
          onSkip: () {},
          onDone: () => doneCount++,
          onPageChanged: visitedPages.add,
          pageIndicatorSemanticsBuilder: (current, total) =>
              'Trang $current / $total',
        ),
      ),
    );

    expect(find.text('Tiêu đề 1'), findsOneWidget);
    expect(find.text('Bỏ qua'), findsOneWidget);
    expect(find.text('Tiếp tục'), findsOneWidget);
    expect(find.bySemanticsLabel('Trang 1 / 3'), findsOneWidget);

    await tester.tap(find.text('Tiếp tục'));
    await tester.pumpAndSettle();

    expect(find.text('Tiêu đề 2'), findsOneWidget);
    expect(find.bySemanticsLabel('Trang 2 / 3'), findsOneWidget);

    await tester.drag(find.byType(PageView), const Offset(-400, 0));
    await tester.pumpAndSettle();

    expect(find.text('Tiêu đề 3'), findsOneWidget);
    expect(find.text('Bỏ qua'), findsNothing);
    expect(find.text('Tiếp tục'), findsNothing);
    expect(find.text('Bắt đầu'), findsOneWidget);
    expect(find.bySemanticsLabel('Trang 3 / 3'), findsOneWidget);
    expect(visitedPages, [1, 2]);

    await tester.tap(find.text('Bắt đầu'));
    expect(doneCount, 1);
  });

  testWidgets('bấm Bỏ qua gọi onSkip khi chưa ở trang cuối', (tester) async {
    var skipCount = 0;
    await tester.pumpWidget(
      buildHarness(
        KitOnboarding(
          slides: buildSlides(count: 2),
          nextLabel: 'Tiếp',
          doneLabel: 'Xong',
          skipLabel: 'Bỏ qua',
          onSkip: () => skipCount++,
          onDone: () {},
        ),
      ),
    );

    await tester.tap(find.text('Bỏ qua'));
    expect(skipCount, 1);
  });

  testWidgets('một trang duy nhất hiển thị ngay doneLabel và ẩn Bỏ qua', (
    tester,
  ) async {
    var doneCount = 0;
    await tester.pumpWidget(
      buildHarness(
        KitOnboarding(
          slides: buildSlides(count: 1),
          nextLabel: 'Tiếp',
          doneLabel: 'Bắt đầu ngay',
          skipLabel: 'Bỏ qua',
          onSkip: () {},
          onDone: () => doneCount++,
        ),
      ),
    );

    expect(find.text('Bỏ qua'), findsNothing);
    expect(find.text('Tiếp'), findsNothing);
    expect(find.text('Bắt đầu ngay'), findsOneWidget);

    await tester.tap(find.text('Bắt đầu ngay'));
    expect(doneCount, 1);
  });

  for (final (platform, disableAnimations, reduceMotion) in const [
    ('Android (disableAnimations)', true, false),
    ('iOS (reduceMotion)', false, true),
  ]) {
    testWidgets('$platform chuyển trang ngay lập tức khi bấm Tiếp', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildHarness(
          KitOnboarding(
            slides: buildSlides(count: 2),
            nextLabel: 'Tiếp',
            doneLabel: 'Xong',
            onDone: () {},
          ),
          disableAnimations: disableAnimations,
          reduceMotion: reduceMotion,
        ),
      );

      await tester.tap(find.text('Tiếp'));
      await tester.pump();

      expect(find.text('Tiêu đề 2'), findsOneWidget);
      expect(find.text('Xong'), findsOneWidget);
    });
  }

  testWidgets('hủy controller nội bộ và chuyển controller ngoài an toàn', (
    tester,
  ) async {
    final externalController = PageController(initialPage: 1);
    addTearDown(externalController.dispose);

    await tester.pumpWidget(
      buildHarness(
        KitOnboarding(
          slides: buildSlides(),
          nextLabel: 'Tiếp',
          doneLabel: 'Xong',
          onDone: () {},
        ),
      ),
    );
    expect(find.text('Tiêu đề 1'), findsOneWidget);

    await tester.pumpWidget(
      buildHarness(
        KitOnboarding(
          controller: externalController,
          slides: buildSlides(),
          nextLabel: 'Tiếp',
          doneLabel: 'Xong',
          onDone: () {},
        ),
      ),
    );

    // Gỡ widget hoàn toàn để kiểm tra dispose sạch.
    await tester.pumpWidget(buildHarness(const SizedBox.shrink()));
    expect(tester.takeException(), isNull);
  });

  test('assert khi slides rỗng hoặc skipLabel/onSkip không đồng bộ', () {
    expect(
      () => KitOnboarding(
        slides: const [],
        nextLabel: 'Tiếp',
        doneLabel: 'Xong',
        onDone: () {},
      ),
      throwsAssertionError,
    );
    expect(
      () => KitOnboarding(
        slides: buildSlides(count: 1),
        nextLabel: 'Tiếp',
        doneLabel: 'Xong',
        skipLabel: 'Bỏ qua',
        onDone: () {},
      ),
      throwsAssertionError,
    );
    expect(
      () => KitOnboarding(
        slides: buildSlides(count: 1),
        nextLabel: 'Tiếp',
        doneLabel: 'Xong',
        onSkip: () {},
        onDone: () {},
      ),
      throwsAssertionError,
    );
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          KitOnboarding(
            slides: buildSlides(count: 2),
            nextLabel: 'Tiếp',
            doneLabel: 'Xong',
            skipLabel: 'Bỏ qua',
            onSkip: () {},
            onDone: () {},
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitOnboarding));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Tiêu đề 1'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        KitOnboarding(
          slides: const [
            KitOnboardingSlide(
              visual: Icon(Icons.bolt_outlined, size: 48),
              title: 'Khởi đầu ứng dụng mới nhanh chóng và đồng bộ',
              description:
                  'Mọi trang giới thiệu tự động co giãn và cuộn mượt mà ngay cả '
                  'khi màn hình nhỏ và cỡ chữ phóng to gấp đôi.',
            ),
            KitOnboardingSlide(
              visual: Icon(Icons.check_circle_outline, size: 48),
              title: 'Hoàn tất thiết lập',
              description: 'Sẵn sàng trải nghiệm ngay.',
            ),
          ],
          nextLabel: 'Tiếp tục bước kế tiếp',
          doneLabel: 'Bắt đầu sử dụng',
          skipLabel: 'Bỏ qua',
          onSkip: () {},
          onDone: () {},
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
