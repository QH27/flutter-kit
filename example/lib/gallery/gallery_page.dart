import 'package:material_ui/material_ui.dart';

import '../core/l10n/app_localizations.dart';
import 'display/kit_button_page.dart';
import 'feedback/kit_bottom_sheet_page.dart';
import 'feedback/kit_dialog_page.dart';
import 'feedback/kit_empty_state_page.dart';
import 'feedback/kit_error_state_page.dart';
import 'feedback/kit_offline_banner_page.dart';
import 'feedback/kit_snackbar_page.dart';
import 'gallery_scaffold.dart';
import 'theme/kit_theme_page.dart';

/// Danh sách mọi trang xem thử.
class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  static const _pages = <({String title, Widget page})>[
    (title: 'KitTheme', page: KitThemePage()),
    (title: 'KitButton', page: KitButtonPage()),
    (title: 'KitBottomSheet', page: KitBottomSheetPage()),
    (title: 'KitDialog', page: KitDialogPage()),
    (title: 'KitSnackbar', page: KitSnackbarPage()),
    (title: 'KitEmptyState', page: KitEmptyStatePage()),
    (title: 'KitErrorState', page: KitErrorStatePage()),
    (title: 'KitOfflineBanner', page: KitOfflineBannerPage()),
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
