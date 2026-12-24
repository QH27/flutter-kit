import 'package:example/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Mở app giống `main.dart`, trên máy đặt ngôn ngữ [locale].
Future<void> pumpApp(
  WidgetTester tester, {
  Locale locale = const Locale('vi'),
}) async {
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  await tester.pumpWidget(
    ProviderScope(retry: (_, _) => null, child: const App()),
  );
}
