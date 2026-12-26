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
        child: Scaffold(bottomNavigationBar: child),
      ),
    );
  }

  List<KitNavDestination> sampleDestinations() => const [
    KitNavDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: 'Trang chủ',
    ),
    KitNavDestination(
      icon: Icon(Icons.notifications_outlined),
      selectedIcon: Icon(Icons.notifications),
      label: 'Thông báo',
    ),
    KitNavDestination(
      icon: Icon(Icons.person_outline),
      selectedIcon: Icon(Icons.person),
      label: 'Hồ sơ',
    ),
  ];

  testWidgets('chuyển tab gọi onSelected đúng chỉ số và đổi selectedIcon', (
    tester,
  ) async {
    int selected = 0;
    await tester.pumpWidget(
      buildHarness(
        StatefulBuilder(
          builder: (context, setState) => KitBottomNav(
            selectedIndex: selected,
            destinations: sampleDestinations(),
            onSelected: (index) => setState(() => selected = index),
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.home), findsOneWidget);
    expect(find.byIcon(Icons.notifications_outlined), findsOneWidget);

    await tester.tap(find.text('Thông báo'));
    await tester.pumpAndSettle();

    expect(selected, 1);
    expect(find.byIcon(Icons.notifications), findsOneWidget);
    expect(find.byIcon(Icons.home_outlined), findsOneWidget);
  });

  testWidgets('hiển thị badge số, maxCount+, dot và ẩn badge khi count = 0', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildHarness(
        KitBottomNav(
          selectedIndex: 0,
          onSelected: (_) {},
          destinations: const [
            KitNavDestination(
              icon: Icon(Icons.home_outlined),
              label: 'Trang chủ',
              badgeCount: 5,
            ),
            KitNavDestination(
              icon: Icon(Icons.notifications_outlined),
              label: 'Thông báo',
              badgeCount: 150,
              badgeMaxCount: 99,
            ),
            KitNavDestination(
              icon: Icon(Icons.mail_outlined),
              label: 'Tin nhắn',
              showBadgeDot: true,
            ),
            KitNavDestination(
              icon: Icon(Icons.person_outline),
              label: 'Hồ sơ',
              badgeCount: 0,
            ),
          ],
        ),
      ),
    );

    expect(find.text('5'), findsOneWidget);
    expect(find.text('99+'), findsOneWidget);
    expect(find.text('0'), findsNothing);
    // Chỉ có 3 Badge (count 5, count 99+, dot); mục count = 0 không bọc Badge.
    expect(find.byType(Badge), findsNWidgets(3));
  });

  testWidgets('mục có enabled false không kích hoạt onSelected', (
    tester,
  ) async {
    final tapped = <int>[];
    await tester.pumpWidget(
      buildHarness(
        KitBottomNav(
          selectedIndex: 0,
          onSelected: tapped.add,
          destinations: const [
            KitNavDestination(
              icon: Icon(Icons.home_outlined),
              label: 'Trang chủ',
            ),
            KitNavDestination(
              icon: Icon(Icons.lock_outline),
              label: 'Khóa',
              enabled: false,
            ),
          ],
        ),
      ),
    );

    await tester.tap(find.text('Khóa'));
    await tester.pump();

    expect(tapped, isEmpty);
  });

  for (final (platform, disableAnimations, reduceMotion) in const [
    ('Android (disableAnimations)', true, false),
    ('iOS (reduceMotion)', false, true),
  ]) {
    testWidgets('$platform đặt NavigationBar.animationDuration về zero', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildHarness(
          KitBottomNav(
            selectedIndex: 0,
            onSelected: (_) {},
            destinations: sampleDestinations(),
          ),
          disableAnimations: disableAnimations,
          reduceMotion: reduceMotion,
        ),
      );

      final navBar = tester.widget<NavigationBar>(find.byType(NavigationBar));
      expect(navBar.animationDuration, Duration.zero);
    });
  }

  test(
    'assert khi destinations < 2, selectedIndex hoặc badge không hợp lệ',
    () {
      expect(
        () => KitNavDestination(
          icon: const Icon(Icons.home),
          label: 'A',
          badgeCount: -1,
        ),
        throwsAssertionError,
      );
      expect(
        () => KitNavDestination(
          icon: const Icon(Icons.home),
          label: 'A',
          badgeMaxCount: 0,
        ),
        throwsAssertionError,
      );
      expect(
        () => KitBottomNav(
          selectedIndex: 0,
          onSelected: (_) {},
          destinations: const [
            KitNavDestination(icon: Icon(Icons.home), label: 'Chỉ một'),
          ],
        ),
        throwsAssertionError,
      );
      expect(
        () => KitBottomNav(
          selectedIndex: 2,
          onSelected: (_) {},
          destinations: sampleDestinations().take(2).toList(),
        ),
        throwsAssertionError,
      );
    },
  );

  for (final (name, theme) in [
    ('sáng', KitTheme.light()),
    ('tối', KitTheme.dark()),
  ]) {
    testWidgets('hiển thị đúng trên theme $name', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          KitBottomNav(
            selectedIndex: 0,
            onSelected: (_) {},
            destinations: sampleDestinations(),
          ),
          theme: theme,
        ),
      );

      final context = tester.element(find.byType(KitBottomNav));
      expect(context.colorScheme.brightness, theme.colorScheme.brightness);
      expect(find.text('Trang chủ'), findsOneWidget);
    });
  }

  testWidgets('màn hình 320 × 568, chữ 2.0: không tràn', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      buildHarness(
        KitBottomNav(
          selectedIndex: 0,
          onSelected: (_) {},
          destinations: const [
            KitNavDestination(
              icon: Icon(Icons.home_outlined),
              label: 'Trang chủ',
              badgeCount: 120,
            ),
            KitNavDestination(
              icon: Icon(Icons.explore_outlined),
              label: 'Khám phá',
              showBadgeDot: true,
            ),
            KitNavDestination(
              icon: Icon(Icons.person_outline),
              label: 'Tài khoản',
            ),
          ],
        ),
        textScale: 2.0,
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
