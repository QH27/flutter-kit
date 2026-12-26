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
        child: Scaffold(body: SingleChildScrollView(child: child)),
      ),
    );
  }

  testWidgets('hiển thị đủ 4 trạng thái completed, active, upcoming, error', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        const KitTimeline(
          items: [
            KitTimelineItem(
              title: 'Đã hoàn thành',
              subtitle: 'Bước 1 xong',
              timestamp: '09:00',
              status: KitTimelineStatus.completed,
            ),
            KitTimelineItem(
              title: 'Đang xử lý',
              subtitle: 'Bước 2 đang chạy',
              timestamp: '10:00',
              status: KitTimelineStatus.active,
            ),
            KitTimelineItem(
              title: 'Gặp lỗi',
              subtitle: 'Bước 3 lỗi',
              timestamp: '10:30',
              status: KitTimelineStatus.error,
            ),
            KitTimelineItem(
              title: 'Sắp tới',
              subtitle: 'Bước 4 chờ',
              status: KitTimelineStatus.upcoming,
            ),
          ],
        ),
      ),
    );

    expect(find.text('Đã hoàn thành'), findsOneWidget);
    expect(find.text('Đang xử lý'), findsOneWidget);
    expect(find.text('Gặp lỗi'), findsOneWidget);
    expect(find.text('Sắp tới'), findsOneWidget);
    expect(find.text('09:00'), findsOneWidget);
    expect(find.text('Bước 1 xong'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget);
    expect(find.byIcon(Icons.close), findsOneWidget);

    final context = tester.element(find.byType(KitTimeline));
    final checkIcon = tester.widget<Icon>(find.byIcon(Icons.check));
    final closeIcon = tester.widget<Icon>(find.byIcon(Icons.close));
    expect(checkIcon.color, context.colors.onSuccess);
    expect(closeIcon.color, context.colorScheme.onError);

    final activeTitle = tester.widget<Text>(find.text('Đang xử lý'));
    expect(activeTitle.style?.fontWeight, FontWeight.bold);
  });

  testWidgets('danh sách rỗng trả về SizedBox.shrink hoặc emptyWidget', (
    tester,
  ) async {
    await tester.pumpWidget(buildHarness(const KitTimeline(items: [])));
    expect(tester.getSize(find.byType(KitTimeline)), Size.zero);

    await tester.pumpWidget(
      buildHarness(
        const KitTimeline(items: [], emptyWidget: Text('Chưa có mốc nào')),
      ),
    );
    expect(find.text('Chưa có mốc nào'), findsOneWidget);
  });

  testWidgets('một mục duy nhất không vẽ đường nối dọc', (tester) async {
    await tester.pumpWidget(
      buildHarness(
        const KitTimeline(
          items: [
            KitTimelineItem(
              title: 'Mục duy nhất',
              status: KitTimelineStatus.completed,
            ),
          ],
        ),
      ),
    );

    expect(find.text('Mục duy nhất'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget);
    // Chỉ có 1 DecoratedBox cho nút tròn, không có đường nối.
    expect(
      find.descendant(
        of: find.byType(KitTimeline),
        matching: find.byType(DecoratedBox),
      ),
      findsOneWidget,
    );
  });

  testWidgets('hỗ trợ leading, content và padding tùy biến', (tester) async {
    await tester.pumpWidget(
      buildHarness(
        const KitTimeline(
          padding: EdgeInsets.all(20),
          items: [
            KitTimelineItem(
              title: 'Giao hàng',
              leading: Icon(Icons.local_shipping_outlined),
              status: KitTimelineStatus.completed,
              content: Text('Mã đơn: DH-01'),
            ),
          ],
        ),
      ),
    );

    expect(find.byIcon(Icons.local_shipping_outlined), findsOneWidget);
    expect(find.byIcon(Icons.check), findsNothing);
    expect(find.text('Mã đơn: DH-01'), findsOneWidget);
    final padding = tester.widget<Padding>(
      find
          .descendant(
            of: find.byType(KitTimeline),
            matching: find.byType(Padding),
          )
          .first,
    );
    expect(padding.padding, const EdgeInsets.all(20));
  });

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          const KitTimeline(
            items: [
              KitTimelineItem(
                title: 'Hoàn tất',
                status: KitTimelineStatus.completed,
              ),
              KitTimelineItem(
                title: 'Tiếp theo',
                status: KitTimelineStatus.active,
              ),
            ],
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitTimeline));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Hoàn tất'), findsOneWidget);
      expect(find.text('Tiếp theo'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        const KitTimeline(
          padding: EdgeInsets.all(16),
          items: [
            KitTimelineItem(
              title: 'Xác nhận đơn hàng trực tuyến với mã kiểm tra dài',
              subtitle: 'Hệ thống đã đối chiếu thông tin thanh toán và đang tạo phiếu.',
              timestamp: '26/12/2026 09:45',
              status: KitTimelineStatus.completed,
            ),
            KitTimelineItem(
              title: 'Đang bàn giao cho đơn vị vận chuyển nhanh',
              subtitle: 'Dự kiến giao trong khung giờ hành chính.',
              timestamp: '26/12/2026 11:20',
              status: KitTimelineStatus.active,
              content: Text('Ghi chú: Gọi trước khi giao 15 phút.'),
            ),
          ],
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
