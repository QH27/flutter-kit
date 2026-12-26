import 'package:material_ui/material_ui.dart';

import '../core/l10n/app_localizations.dart';
import 'display/kit_avatar_page.dart';
import 'display/kit_badge_page.dart';
import 'display/kit_button_page.dart';
import 'display/kit_card_page.dart';
import 'display/kit_carousel_page.dart';
import 'display/kit_chart_page.dart';
import 'display/kit_chip_page.dart';
import 'display/kit_expandable_text_page.dart';
import 'display/kit_timeline_page.dart';
import 'feedback/kit_bottom_sheet_page.dart';
import 'feedback/kit_dialog_page.dart';
import 'feedback/kit_empty_state_page.dart';
import 'feedback/kit_error_state_page.dart';
import 'feedback/kit_offline_banner_page.dart';
import 'feedback/kit_snackbar_page.dart';
import 'gallery_scaffold.dart';
import 'input/kit_date_field_page.dart';
import 'input/kit_money_field_page.dart';
import 'input/kit_otp_field_page.dart';
import 'input/kit_password_field_page.dart';
import 'input/kit_phone_field_page.dart';
import 'input/kit_quantity_stepper_page.dart';
import 'input/kit_rating_page.dart';
import 'input/kit_search_field_page.dart';
import 'input/kit_select_sheet_page.dart';
import 'input/kit_text_area_page.dart';
import 'input/kit_text_field_page.dart';
import 'navigation/kit_bottom_nav_page.dart';
import 'navigation/kit_onboarding_page.dart';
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
    (title: 'KitTextField', page: KitTextFieldPage()),
    (title: 'KitTextArea', page: KitTextAreaPage()),
    (title: 'KitPasswordField', page: KitPasswordFieldPage()),
    (title: 'KitSearchField', page: KitSearchFieldPage()),
    (title: 'KitQuantityStepper', page: KitQuantityStepperPage()),
    (title: 'KitRating', page: KitRatingPage()),
    (title: 'KitMoneyField', page: KitMoneyFieldPage()),
    (title: 'KitPhoneField', page: KitPhoneFieldPage()),
    (title: 'KitOtpField', page: KitOtpFieldPage()),
    (title: 'KitSelectSheet', page: KitSelectSheetPage()),
    (title: 'KitDateField', page: KitDateFieldPage()),
    (title: 'KitCard', page: KitCardPage()),
    (title: 'KitAvatar', page: KitAvatarPage()),
    (title: 'KitBadge', page: KitBadgePage()),
    (title: 'KitChip', page: KitChipPage()),
    (title: 'KitCarousel', page: KitCarouselPage()),
    (title: 'KitExpandableText', page: KitExpandableTextPage()),
    (title: 'KitTimeline', page: KitTimelinePage()),
    (title: 'KitChart', page: KitChartPage()),
    (title: 'KitBottomNav', page: KitBottomNavPage()),
    (title: 'KitOnboarding', page: KitOnboardingPage()),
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
