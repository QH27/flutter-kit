import 'package:example/gallery/gallery_page.dart';
import 'package:example/gallery/theme/kit_theme_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../pump_app.dart';

void main() {
  testWidgets('bấm một dòng thì mở trang đó, quay lại thì về danh sách', (
    tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.text('KitTheme'));
    await tester.pumpAndSettle();
    expect(find.byType(KitThemePage), findsOneWidget);
    expect(find.byType(GalleryPage), findsNothing);

    await tester.tap(find.byTooltip('Quay lại'));
    await tester.pumpAndSettle();
    expect(find.byType(KitThemePage), findsNothing);
    expect(find.byType(GalleryPage), findsOneWidget);
  });

  testWidgets('mọi trang M2–M5 mở được không tràn ở 320 × 568 với chữ 2.0', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(() {
      tester.view.reset();
      tester.platformDispatcher.clearTextScaleFactorTestValue();
    });

    const pages = [
      'KitButton',
      'KitBottomSheet',
      'KitDialog',
      'KitSnackbar',
      'KitEmptyState',
      'KitErrorState',
      'KitOfflineBanner',
      'KitTextField',
      'KitTextArea',
      'KitPasswordField',
      'KitSearchField',
      'KitQuantityStepper',
      'KitRating',
      'KitMoneyField',
      'KitPhoneField',
      'KitOtpField',
      'KitSelectSheet',
      'KitDateField',
      'KitCard',
      'KitAvatar',
      'KitBadge',
      'KitChip',
      'KitCarousel',
      'KitExpandableText',
      'KitTimeline',
      'KitChart',
      'KitBottomNav',
      'KitOnboarding',
    ];

    await pumpApp(tester);
    for (final title in pages) {
      await tester.scrollUntilVisible(
        find.text(title),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text(title));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: title);

      await tester.tap(find.byTooltip('Quay lại'));
      await tester.pumpAndSettle();
    }
  });
}
