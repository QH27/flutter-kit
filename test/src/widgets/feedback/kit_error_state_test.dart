import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget buildHarness(
    Widget child, {
    ThemeData? theme,
    double textScale = 1.0,
  }) {
    return MaterialApp(
      theme: theme ?? KitTheme.light(),
      home: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
        child: Scaffold(body: child),
      ),
    );
  }

  testWidgets('hiển thị tiêu đề, mô tả và gọi onRetry khi bấm nút', (
    tester,
  ) async {
    var retries = 0;
    await tester.pumpWidget(
      buildHarness(
        KitErrorState(
          title: 'Lỗi kết nối',
          description: 'Không thể liên hệ máy chủ.',
          retryLabel: 'Thử lại',
          onRetry: () => retries++,
        ),
      ),
    );

    expect(find.byIcon(Icons.error_outline), findsOneWidget);
    expect(find.text('Lỗi kết nối'), findsOneWidget);
    expect(find.text('Không thể liên hệ máy chủ.'), findsOneWidget);
    expect(find.text('Thử lại'), findsOneWidget);

    await tester.tap(find.byType(KitButton));
    expect(retries, 1);
  });

  testWidgets('isRetrying hiện vòng xoay tải và chặn bấm thử lại', (
    tester,
  ) async {
    var retries = 0;
    await tester.pumpWidget(
      buildHarness(
        KitErrorState(
          title: 'Lỗi kết nối',
          retryLabel: 'Thử lại',
          isRetrying: true,
          onRetry: () => retries++,
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.tap(find.byType(KitButton));
    expect(retries, 0);
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          KitErrorState(
            title: 'Có lỗi xảy ra',
            description: 'Mô tả lỗi',
            retryLabel: 'Thử lại',
            onRetry: () {},
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitErrorState));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Có lỗi xảy ra'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        KitErrorState(
          title: 'Không thể tải dữ liệu từ máy chủ lúc này',
          description:
              'Vui lòng kiểm tra đường truyền mạng và thử lại sau ít phút.',
          retryLabel: 'Thử kết nối lại',
          onRetry: () {},
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
