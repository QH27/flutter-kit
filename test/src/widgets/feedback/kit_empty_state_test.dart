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

  testWidgets('hiển thị trạng thái mặc định không có mô tả và nút', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        const KitEmptyState(
          icon: Icons.inbox_outlined,
          title: 'Chưa có dữ liệu',
        ),
      ),
    );

    expect(find.byIcon(Icons.inbox_outlined), findsOneWidget);
    expect(find.text('Chưa có dữ liệu'), findsOneWidget);
    expect(find.byType(KitButton), findsNothing);
  });

  testWidgets('hiển thị đầy đủ và gọi onAction khi bấm nút', (tester) async {
    var tapped = 0;
    await tester.pumpWidget(
      buildHarness(
        KitEmptyState(
          icon: Icons.inbox_outlined,
          title: 'Danh sách trống',
          description: 'Thêm mục mới để bắt đầu.',
          actionLabel: 'Thêm mới',
          onAction: () => tapped++,
        ),
      ),
    );

    expect(find.text('Danh sách trống'), findsOneWidget);
    expect(find.text('Thêm mới'), findsOneWidget);
    expect(find.text('Thêm mục mới để bắt đầu.'), findsOneWidget);

    await tester.tap(find.byType(KitButton));
    expect(tapped, 1);
  });

  test('yêu cầu truyền actionLabel và onAction cùng nhau', () {
    expect(
      () => KitEmptyState(
        icon: Icons.inbox_outlined,
        title: 'Trống',
        actionLabel: 'Thử',
      ),
      throwsAssertionError,
    );
    expect(
      () => KitEmptyState(
        icon: Icons.inbox_outlined,
        title: 'Trống',
        onAction: () {},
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
          KitEmptyState(
            icon: Icons.inbox_outlined,
            title: 'Trống',
            description: 'Mô tả',
            actionLabel: 'Tạo',
            onAction: () {},
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitEmptyState));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Trống'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        KitEmptyState(
          icon: Icons.inbox_outlined,
          title: 'Không có nội dung nào phù hợp với bộ lọc hiện tại',
          description:
              'Hãy thử điều chỉnh bộ lọc hoặc tạo một mục mới để tiếp tục.',
          actionLabel: 'Tạo mục mới ngay',
          onAction: () {},
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
