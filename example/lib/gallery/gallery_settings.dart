import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Lựa chọn trên thanh công tắc của gallery, `null` nghĩa là theo cài đặt máy.
typedef GallerySettings = ({
  Brightness? brightness,
  TextScaler? textScaler,
  bool? reduceMotion,
});

final gallerySettingsProvider =
    NotifierProvider<GallerySettingsNotifier, GallerySettings>(
      GallerySettingsNotifier.new,
    );

class GallerySettingsNotifier extends Notifier<GallerySettings> {
  @override
  GallerySettings build() =>
      (brightness: null, textScaler: null, reduceMotion: null);

  void setBrightness(Brightness brightness) {
    state = (
      brightness: brightness,
      textScaler: state.textScaler,
      reduceMotion: state.reduceMotion,
    );
  }

  void setTextScaler(TextScaler textScaler) {
    state = (
      brightness: state.brightness,
      textScaler: textScaler,
      reduceMotion: state.reduceMotion,
    );
  }

  void setReduceMotion(bool reduceMotion) {
    state = (
      brightness: state.brightness,
      textScaler: state.textScaler,
      reduceMotion: reduceMotion,
    );
  }
}
