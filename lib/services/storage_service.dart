// lib/services/storage_service.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/calculation_history.dart';

class StorageService {
  static late SharedPreferences _prefs;

  // Keys
  static const _keyTheme = 'theme_mode';
  static const _keyPrecision = 'decimal_precision';
  static const _keyAngle = 'angle_mode';
  static const _keyHaptic = 'haptic_enabled';
  static const _keySound = 'sound_enabled';
  static const _keyHistorySize = 'history_size';
  static const _keyHistory = 'calc_history';

  // -------------------------------
  // INIT
  // -------------------------------
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // -------------------------------
  // THEME MODE (String)
  // -------------------------------
  static Future<void> saveThemeMode(String mode) async {
    await _prefs.setString(_keyTheme, mode);
  }

  static String getThemeMode() {
    return _prefs.getString(_keyTheme) ?? "system";
  }

  // -------------------------------
  // DECIMAL PRECISION (int)
  // -------------------------------
  static Future<void> saveDecimalPrecision(int value) async {
    await _prefs.setInt(_keyPrecision, value);
  }

  static int getDecimalPrecision() {
    return _prefs.getInt(_keyPrecision) ?? 2;
  }

  // -------------------------------
  // ANGLE MODE (bool)
  // -------------------------------
  static Future<void> saveAngleMode(bool isDegree) async {
    await _prefs.setBool(_keyAngle, isDegree);
  }

  static bool getAngleMode() {
    return _prefs.getBool(_keyAngle) ?? true;
  }

  // -------------------------------
  // HAPTIC FEEDBACK (bool)
  // -------------------------------
  static Future<void> saveHapticEnabled(bool value) async {
    await _prefs.setBool(_keyHaptic, value);
  }

  static bool getHapticEnabled() {
    return _prefs.getBool(_keyHaptic) ?? true;
  }

  // -------------------------------
  // SOUND EFFECT (bool)
  // -------------------------------
  static Future<void> saveSoundEnabled(bool value) async {
    await _prefs.setBool(_keySound, value);
  }

  static bool getSoundEnabled() {
    return _prefs.getBool(_keySound) ?? true;
  }

  // -------------------------------
  // HISTORY LIMIT (int)
  // -------------------------------
  static Future<void> saveHistorySize(int value) async {
    await _prefs.setInt(_keyHistorySize, value);
  }

  static int getHistorySize() {
    return _prefs.getInt(_keyHistorySize) ?? 50;
  }

  // -------------------------------
  // SAVE FULL HISTORY LIST
  // -------------------------------
  static Future<void> saveHistoryList(List<CalculationHistory> items) async {
    final jsonList = items.map((e) => jsonEncode(e.toJson())).toList();
    await _prefs.setStringList(_keyHistory, jsonList);
  }

  // -------------------------------
  // LOAD FULL HISTORY LIST
  // -------------------------------
  static List<CalculationHistory> getHistoryList() {
    final jsonList = _prefs.getStringList(_keyHistory) ?? [];

    return jsonList.map((jsonStr) {
      final map = jsonDecode(jsonStr);
      return CalculationHistory.fromJson(map);
    }).toList();
  }
}
