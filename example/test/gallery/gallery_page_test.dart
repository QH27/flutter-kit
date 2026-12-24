import 'package:example/gallery/gallery_page.dart';
import 'package:example/gallery/theme/kit_theme_page.dart';
import 'package:flutter_test/flutter_test.dart';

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
}
