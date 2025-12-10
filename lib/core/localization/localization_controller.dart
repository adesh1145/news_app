import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Localization controller for managing app language with GetX
class LocalizationController extends GetxController {
  static LocalizationController get to => Get.find<LocalizationController>();

  final _storage = GetStorage();
  static const String _localeKey = 'locale';

  /// Supported locales
  static const List<Locale> supportedLocales = [
    Locale('en'), // English
    Locale('hi'), // Hindi
  ];

  /// Locale display names
  static const Map<String, String> localeNames = {
    'en': 'English',
    'hi': 'हिंदी',
  };

  /// Observable current locale
  final Rx<Locale> _currentLocale = const Locale('en').obs;
  Locale get currentLocale => _currentLocale.value;

  /// Get display name for current locale
  String get currentLocaleName =>
      localeNames[_currentLocale.value.languageCode] ?? 'English';

  @override
  void onInit() {
    super.onInit();
    _loadLocale();
  }

  /// Load saved locale preference
  void _loadLocale() {
    final savedLocale = _storage.read<String>(_localeKey);
    if (savedLocale != null) {
      final locale = Locale(savedLocale);
      if (supportedLocales.contains(locale)) {
        _currentLocale.value = locale;
      }
    }
  }

  /// Change app locale
  void changeLocale(Locale locale) {
    if (!supportedLocales.contains(locale)) return;

    _currentLocale.value = locale;
    _storage.write(_localeKey, locale.languageCode);
    Get.updateLocale(locale);
  }

  /// Change locale by language code
  void changeLocaleByCode(String languageCode) {
    changeLocale(Locale(languageCode));
  }

  /// Get locale by language code
  Locale? getLocaleByCode(String languageCode) {
    try {
      return supportedLocales.firstWhere(
        (locale) => locale.languageCode == languageCode,
      );
    } catch (_) {
      return null;
    }
  }
}
