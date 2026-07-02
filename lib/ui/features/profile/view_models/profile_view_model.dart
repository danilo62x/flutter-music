import 'package:flutter/foundation.dart';

import '../../../../data/repositories/profile_repository.dart';
import '../../../../domain/models/user_profile.dart';

/// Audio quality tiers offered on the profile / settings screen.
enum AudioQuality { normal, high, lossless }

/// Drives the profile / settings screen. Seeds synchronously in the
/// constructor so the view has content immediately.
class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel(this._repository) {
    _profile = _repository.seedProfile();
  }

  final ProfileRepository _repository;

  late UserProfile _profile;
  AudioQuality _quality = AudioQuality.high;
  bool _downloadOverWifiOnly = true;
  bool _explicitAllowed = true;
  bool _darkTheme = false;
  final int _downloads = 132;
  final double _storageUsedGb = 3.4;

  UserProfile get profile => _profile;
  AudioQuality get quality => _quality;
  bool get downloadOverWifiOnly => _downloadOverWifiOnly;
  bool get explicitAllowed => _explicitAllowed;
  bool get darkTheme => _darkTheme;
  int get downloads => _downloads;
  double get storageUsedGb => _storageUsedGb;

  String get qualityLabel => switch (_quality) {
        AudioQuality.normal => 'Normal',
        AudioQuality.high => 'Alta',
        AudioQuality.lossless => 'Lossless',
      };

  void setQuality(AudioQuality value) {
    _quality = value;
    notifyListeners();
  }

  void setDownloadOverWifiOnly(bool value) {
    _downloadOverWifiOnly = value;
    notifyListeners();
  }

  void setExplicitAllowed(bool value) {
    _explicitAllowed = value;
    notifyListeners();
  }

  void setDarkTheme(bool value) {
    _darkTheme = value;
    notifyListeners();
  }
}
