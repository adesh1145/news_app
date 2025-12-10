import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Theme controller for managing app theme state with GetX
class ThemeController extends GetxController {
  static ThemeController get to => Get.find<ThemeController>();

  final _storage = GetStorage();
  static const String _themeKey = 'theme_mode';

  /// Observable theme mode
  final Rx<ThemeMode> _themeMode = ThemeMode.system.obs;
  ThemeMode get themeMode => _themeMode.value;

  /// Check if dark mode is currently active
  bool get isDarkMode {
    if (_themeMode.value == ThemeMode.system) {
      return Get.isPlatformDarkMode;
    }
    return _themeMode.value == ThemeMode.dark;
  }

  @override
  void onInit() {
    super.onInit();
    _loadTheme();
  }

  /// Load saved theme preference
  void _loadTheme() {
    final savedTheme = _storage.read<String>(_themeKey);
    if (savedTheme != null) {
      _themeMode.value = ThemeMode.values.firstWhere(
        (mode) => mode.name == savedTheme,
        orElse: () => ThemeMode.system,
      );
    }
  }

  /// Set theme mode and persist
  void setThemeMode(ThemeMode mode) {
    _themeMode.value = mode;
    _storage.write(_themeKey, mode.name);
    Get.changeThemeMode(mode);
  }

  /// Toggle between light and dark (ignoring system)
  void toggleTheme() {
    if (isDarkMode) {
      setThemeMode(ThemeMode.light);
    } else {
      setThemeMode(ThemeMode.dark);
    }
  }

  /// Set to light mode
  void setLightMode() => setThemeMode(ThemeMode.light);

  /// Set to dark mode
  void setDarkMode() => setThemeMode(ThemeMode.dark);

  /// Set to system mode
  void setSystemMode() => setThemeMode(ThemeMode.system);
}
