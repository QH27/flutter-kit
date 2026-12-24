import 'package:flutter_kit/flutter_kit.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/l10n/app_localizations.dart';
import 'gallery/gallery_page.dart';
import 'gallery/gallery_settings.dart';

/// Gốc của app, áp [GallerySettings] lên cài đặt của máy.
///
/// [MediaQuery] nằm trên [MaterialApp] để dialog và bottom sheet, vốn mở ở
/// Navigator gốc, cũng đổi theo thanh công tắc của gallery.
class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(gallerySettingsProvider);
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        platformBrightness: settings.brightness,
        textScaler: settings.textScaler,
        // Mỗi hệ điều hành báo giảm chuyển động bằng một cờ riêng.
        disableAnimations: settings.reduceMotion,
        reduceMotion: settings.reduceMotion,
      ),
      child: const _AppView(),
    );
  }
}

class _AppView extends StatelessWidget {
  const _AppView();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: KitTheme.light(),
      darkTheme: KitTheme.dark(),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const GalleryPage(),
    );
  }
}
