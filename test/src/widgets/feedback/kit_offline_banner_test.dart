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

  testWidgets('hiển thị banner khi isOffline là true và gọi onAction', (
    tester,
  ) async {
    var tapped = 0;
    await tester.pumpWidget(
      buildHarness(
        KitOfflineBanner(
          isOffline: true,
          message: 'Không có kết nối mạng',
          actionLabel: 'Thử lại',
          onAction: () => tapped++,
        ),
      ),
    );

    expect(find.byIcon(Icons.wifi_off), findsOneWidget);
    expect(find.text('Không có kết nối mạng'), findsOneWidget);
    expect(find.text('Thử lại'), findsOneWidget);
    expect(
      tester.getSize(find.byType(KitOfflineBanner)).height,
      greaterThan(0),
    );

    await tester.tap(find.text('Thử lại'));
    expect(tapped, 1);
  });

  testWidgets('thu gọn về chiều cao 0 khi isOffline là false', (tester) async {
    await tester.pumpWidget(
      buildHarness(
        const KitOfflineBanner(
          isOffline: true,
          message: 'Không có kết nối mạng',
        ),
      ),
    );
    expect(
      tester.getSize(find.byType(KitOfflineBanner)).height,
      greaterThan(0),
    );

    await tester.pumpWidget(
      buildHarness(
        const KitOfflineBanner(
          isOffline: false,
          message: 'Không có kết nối mạng',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.getSize(find.byType(KitOfflineBanner)).height, 0);
  });

  test('yêu cầu truyền actionLabel và onAction cùng nhau', () {
    expect(
      () => KitOfflineBanner(
        isOffline: true,
        message: 'Mất mạng',
        actionLabel: 'Thử lại',
      ),
      throwsAssertionError,
    );
    expect(
      () => KitOfflineBanner(
        isOffline: true,
        message: 'Mất mạng',
        onAction: () {},
      ),
      throwsAssertionError,
    );
  });

  for (final (platform, disableAnimations, reduceMotion) in const [
    ('Android (disableAnimations)', true, false),
    ('iOS (reduceMotion)', false, true),
  ]) {
    testWidgets('$platform chuyển trạng thái ngay sau một lần pump', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildHarness(
          const KitOfflineBanner(
            isOffline: true,
            message: 'Không có kết nối mạng',
          ),
          disableAnimations: disableAnimations,
          reduceMotion: reduceMotion,
        ),
      );
      expect(
        tester.getSize(find.byType(KitOfflineBanner)).height,
        greaterThan(0),
      );

      await tester.pumpWidget(
        buildHarness(
          const KitOfflineBanner(
            isOffline: false,
            message: 'Không có kết nối mạng',
          ),
          disableAnimations: disableAnimations,
          reduceMotion: reduceMotion,
        ),
      );
      await tester.pump();

      expect(tester.getSize(find.byType(KitOfflineBanner)).height, 0);
    });
  }

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          KitOfflineBanner(
            isOffline: true,
            message: 'Đang ngoại tuyến',
            actionLabel: 'Thử lại',
            onAction: () {},
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitOfflineBanner));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Đang ngoại tuyến'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        KitOfflineBanner(
          isOffline: true,
          message: 'Mất kết nối internet, dữ liệu tạm thời chưa thể đồng bộ',
          actionLabel: 'Kiểm tra lại ngay',
          onAction: () {},
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
