// lib/providers/theme_provider.dart
import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeProvider() {
    _loadFromPrefs();
  }

  ThemeMode get themeMode => _themeMode;

  ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFF1E1E1E),
    scaffoldBackgroundColor: const Color(0xFFF5F5F5),
    // add additional customization per spec
  );

  ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF121212),
    scaffoldBackgroundColor: const Color(0xFF121212),
    // add additional customization per spec
  );

  void setTheme(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
    StorageService.saveThemeMode(_modeToString(mode));
  }

  void toggleTheme() {
    if (_themeMode == ThemeMode.dark) setTheme(ThemeMode.light);
    else if (_themeMode == ThemeMode.light) setTheme(ThemeMode.dark);
    else setTheme(ThemeMode.dark);
  }

  // load from SharedPreferences
  Future<void> _loadFromPrefs() async {
    final s = StorageService.getThemeMode();
    if (s == null) return;
    _themeMode = _stringToMode(s);
    notifyListeners();
  }

  String _modeToString(ThemeMode m) {
    switch (m) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      default:
        return 'system';
    }
  }

  ThemeMode _stringToMode(String s) {
    switch (s) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }
}
