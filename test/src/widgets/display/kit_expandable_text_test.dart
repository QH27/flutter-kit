import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const longText =
      'Flutter Kit cung cấp bộ widget dùng chung theo chuẩn Material 3, '
      'đồng bộ màu sắc, kiểu chữ, khoảng cách, bo góc và thời lượng chuyển '
      'động từ theme. Khi nội dung vượt quá số dòng giới hạn, widget tự động '
      'hiển thị nút mở rộng để người dùng xem toàn bộ đoạn văn bản mà không '
      'cần phải cắt bớt thông tin quan trọng trên giao diện ứng dụng.';

  Widget buildHarness(
    Widget child, {
    ThemeData? theme,
    double textScale = 1.0,
    bool disableAnimations = false,
    bool reduceMotion = false,
    double? width,
  }) {
    final content = width == null
        ? child
        : SizedBox(width: width, child: child);
    return MaterialApp(
      theme: theme ?? KitTheme.light(),
      home: MediaQuery(
        data: MediaQueryData(
          textScaler: TextScaler.linear(textScale),
          disableAnimations: disableAnimations,
          reduceMotion: reduceMotion,
        ),
        child: Scaffold(body: Center(child: content)),
      ),
    );
  }

  testWidgets('ẩn nút mở rộng khi văn bản ngắn vừa trong trimLines', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        const KitExpandableText(
          text: 'Văn bản ngắn.',
          expandLabel: 'Xem thêm',
          collapseLabel: 'Thu gọn',
        ),
        width: 320,
      ),
    );

    expect(find.text('Văn bản ngắn.'), findsOneWidget);
    expect(find.text('Xem thêm'), findsNothing);
    expect(find.text('Thu gọn'), findsNothing);
    expect(find.byType(TextButton), findsNothing);
  });

  testWidgets('mở rộng và thu gọn văn bản dài, gọi onExpandedChanged', (
    tester,
  ) async {
    final events = <bool>[];
    await tester.pumpWidget(
      buildHarness(
        KitExpandableText(
          text: longText,
          expandLabel: 'Xem thêm',
          collapseLabel: 'Thu gọn',
          onExpandedChanged: events.add,
        ),
        width: 320,
      ),
    );

    expect(find.text('Xem thêm'), findsOneWidget);
    expect(find.text('Thu gọn'), findsNothing);
    final collapsedText = tester.widget<Text>(find.text(longText));
    expect(collapsedText.maxLines, 3);
    expect(collapsedText.overflow, TextOverflow.ellipsis);

    await tester.tap(find.text('Xem thêm'));
    await tester.pumpAndSettle();

    expect(find.text('Thu gọn'), findsOneWidget);
    expect(find.text('Xem thêm'), findsNothing);
    final expandedText = tester.widget<Text>(find.text(longText));
    expect(expandedText.maxLines, isNull);
    expect(expandedText.overflow, TextOverflow.visible);
    expect(events, [true]);

    await tester.tap(find.text('Thu gọn'));
    await tester.pumpAndSettle();

    expect(find.text('Xem thêm'), findsOneWidget);
    expect(find.text('Thu gọn'), findsNothing);
    expect(events, [true, false]);
  });

  testWidgets('initiallyExpanded true bắt đầu ở trạng thái mở rộng', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        const KitExpandableText(
          text: longText,
          expandLabel: 'Xem thêm',
          collapseLabel: 'Thu gọn',
          initiallyExpanded: true,
        ),
        width: 320,
      ),
    );

    expect(find.text('Thu gọn'), findsOneWidget);
    final textWidget = tester.widget<Text>(find.text(longText));
    expect(textWidget.maxLines, isNull);
  });

  testWidgets('đo theo TextScaler: văn bản vừa 2 dòng ở 1.0 nhưng tràn ở 2.0', (
    tester,
  ) async {
    const mediumText = 'Một hai ba bốn năm sáu bảy tám chín';

    await tester.pumpWidget(
      buildHarness(
        const KitExpandableText(
          text: mediumText,
          expandLabel: 'Xem thêm',
          collapseLabel: 'Thu gọn',
          trimLines: 2,
        ),
        width: 320,
        textScale: 1.0,
      ),
    );

    expect(find.text('Xem thêm'), findsNothing);

    await tester.pumpWidget(
      buildHarness(
        const KitExpandableText(
          text: mediumText,
          expandLabel: 'Xem thêm',
          collapseLabel: 'Thu gọn',
          trimLines: 2,
        ),
        width: 320,
        textScale: 2.0,
      ),
    );

    expect(find.text('Xem thêm'), findsOneWidget);
  });

  testWidgets('văn bản rỗng thu gọn hoàn toàn và không hiện nút', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        const KitExpandableText(
          text: '',
          expandLabel: 'Xem thêm',
          collapseLabel: 'Thu gọn',
        ),
      ),
    );

    expect(tester.getSize(find.byType(KitExpandableText)), Size.zero);
    expect(find.byType(TextButton), findsNothing);
  });

  testWidgets('vùng chạm của nút mở rộng đạt tối thiểu 48 × 48 dp', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        const KitExpandableText(
          text: longText,
          expandLabel: 'Xem',
          collapseLabel: 'Ẩn',
        ),
        width: 320,
      ),
    );

    final size = tester.getSize(find.byType(TextButton));
    expect(size.width, greaterThanOrEqualTo(kMinInteractiveDimension));
    expect(size.height, greaterThanOrEqualTo(kMinInteractiveDimension));
  });

  for (final (platform, disableAnimations, reduceMotion) in const [
    ('Android (disableAnimations)', true, false),
    ('iOS (reduceMotion)', false, true),
  ]) {
    testWidgets('$platform mở rộng và thu gọn không dùng AnimatedSize', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildHarness(
          const KitExpandableText(
            text: longText,
            expandLabel: 'Xem thêm',
            collapseLabel: 'Thu gọn',
          ),
          width: 320,
          disableAnimations: disableAnimations,
          reduceMotion: reduceMotion,
        ),
      );

      expect(find.byType(AnimatedSize), findsNothing);
      await tester.tap(find.text('Xem thêm'));
      await tester.pump();
      expect(find.text('Thu gọn'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Thu gọn'));
      await tester.pump();
      expect(find.text('Xem thêm'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  test('yêu cầu trimLines >= 1', () {
    expect(
      () => KitExpandableText(
        text: 'Xin chào',
        expandLabel: 'Xem thêm',
        collapseLabel: 'Thu gọn',
        trimLines: 0,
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
          const KitExpandableText(
            text: longText,
            expandLabel: 'Xem thêm',
            collapseLabel: 'Thu gọn',
          ),
          theme: theme,
          width: 320,
        ),
      );

      final context = tester.element(find.byType(KitExpandableText));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Xem thêm'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        const SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: KitExpandableText(
            text: longText,
            expandLabel: 'Xem thêm nội dung chi tiết',
            collapseLabel: 'Thu gọn nội dung',
            trimLines: 2,
          ),
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
    await tester.tap(find.byType(TextButton));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
