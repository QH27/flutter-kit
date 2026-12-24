import 'package:material_ui/material_ui.dart';

import '../core/l10n/app_localizations.dart';
import 'gallery_scaffold.dart';
import 'theme/kit_theme_page.dart';

/// Danh sách mọi trang xem thử.
class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  static const _pages = <({String title, Widget page})>[
    (title: 'KitTheme', page: KitThemePage()),
  ];

  @override
  Widget build(BuildContext context) {
    return GalleryScaffold(
      title: AppLocalizations.of(context).appTitle,
      body: ListView(
        children: [
          for (final (:title, :page) in _pages)
            ListTile(
              title: Text(title),
              onTap: () =>
                  Navigator.of(context)
                      .push(MaterialPageRoute<void>(builder: (_) => page)),
            ),
        ],
      ),
    );
  }
}
