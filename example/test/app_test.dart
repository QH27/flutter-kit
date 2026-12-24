import 'package:example/gallery/gallery_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'pump_app.dart';

void main() {
  for (final (locale, darkTheme, back) in const [
    (Locale('vi'), 'Nền tối', 'Quay lại'),
    (Locale('en'), 'Dark theme', 'Back'),
    // Ngôn ngữ app không có thì dùng tiếng Anh.
    (Locale('fr'), 'Dark theme', 'Back'),
  ]) {
    testWidgets('máy đặt $locale: chuỗi của app và của Material', (
      tester,
    ) async {
      await pumpApp(tester, locale: locale);

      expect(find.text(darkTheme), findsOneWidget);
      final context = tester.element(find.byType(GalleryPage));
      expect(MaterialLocalizations.of(context).backButtonTooltip, back);
    });
  }
}
