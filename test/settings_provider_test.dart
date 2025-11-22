import 'package:flutter_test/flutter_test.dart';
import 'package:advanced_calculator/providers/settings_provider.dart';
import 'package:flutter/material.dart';

void main() {
  group('SettingsProvider', () {
    late SettingsProvider settings;

    setUp(() {
      settings = SettingsProvider();
    });

    test('Default values are correct', () {
      expect(settings.themeMode, ThemeMode.system);
      expect(settings.decimalPrecision, 2);
      expect(settings.soundEnabled, true);
      expect(settings.hapticEnabled, true);
    });

    test('Change theme mode', () {
      settings.updateTheme(ThemeMode.dark);

      expect(settings.themeMode, ThemeMode.dark);
    });

    test('Change decimal precision', () {
      settings.updatePrecision(5);
      expect(settings.decimalPrecision, 5);
    });

    test('Change angle mode', () {
      settings.updateAngle(false);
      expect(settings.isDegree, false);
    });
  });
}
