import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsProvider();

  // Theme
  ThemeMode themeMode = ThemeMode.system;

  // Decimal precision
  int decimalPrecision = 2;

  // Angle mode (Degrees/Radians)
  bool isDegree = true;

  // Haptics
  bool hapticEnabled = true;

  // Sound
  bool soundEnabled = true;

  // History size
  int historySize = 50;

  // -----------------------------------------------------
  // LOAD SETTINGS FROM STORAGE
  // -----------------------------------------------------
  Future<void> loadSettings() async {
    themeMode = _convertTheme(StorageService.getThemeMode());
    decimalPrecision = StorageService.getDecimalPrecision();
    isDegree = StorageService.getAngleMode();
    hapticEnabled = StorageService.getHapticEnabled();
    soundEnabled = StorageService.getSoundEnabled();
    historySize = StorageService.getHistorySize();

    notifyListeners();
  }

  // ---------------- Helper ----------------
  ThemeMode _convertTheme(String? mode) {
    switch (mode) {
      case "light": return ThemeMode.light;
      case "dark": return ThemeMode.dark;
      default: return ThemeMode.system;
    }
  }

  // -----------------------------------------------------
  // UPDATE FUNCTIONS
  // -----------------------------------------------------
  void updateTheme(ThemeMode mode) {
    themeMode = mode;

    StorageService.saveThemeMode(
        mode == ThemeMode.light ? "light" :
        mode == ThemeMode.dark ? "dark" : "system"
    );

    notifyListeners();
  }

  void updatePrecision(int value) {
    decimalPrecision = value;
    StorageService.saveDecimalPrecision(value);
    notifyListeners();
  }

  void updateAngle(bool deg) {
    isDegree = deg;
    StorageService.saveAngleMode(deg);
    notifyListeners();
  }

  void updateHaptic(bool val) {
    hapticEnabled = val;
    StorageService.saveHapticEnabled(val);
    notifyListeners();
  }

  void updateSound(bool val) {
    soundEnabled = val;
    StorageService.saveSoundEnabled(val);
    notifyListeners();
  }

  void updateHistorySize(int size) {
    historySize = size;
    StorageService.saveHistorySize(size);
    notifyListeners();
  }
}
