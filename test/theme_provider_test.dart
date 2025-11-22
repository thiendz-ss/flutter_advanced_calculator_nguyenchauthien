import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:advanced_calculator/providers/theme_provider.dart';

void main() {
  group("ThemeProvider Tests", () {
    test("Default theme mode should be system", () {
      final themeProvider = ThemeProvider();
      expect(themeProvider.themeMode, ThemeMode.system);
    });

    test("Toggle theme: light → dark", () {
      final themeProvider = ThemeProvider();

      // set light
      themeProvider.setTheme(ThemeMode.light);
      expect(themeProvider.themeMode, ThemeMode.light);

      // toggle → dark
      themeProvider.toggleTheme();
      expect(themeProvider.themeMode, ThemeMode.dark);
    });

    test("Toggle theme: dark → light", () {
      final themeProvider = ThemeProvider();

      themeProvider.setTheme(ThemeMode.dark);
      expect(themeProvider.themeMode, ThemeMode.dark);

      themeProvider.toggleTheme();
      expect(themeProvider.themeMode, ThemeMode.light);
    });

    test("Set specific theme", () {
      final themeProvider = ThemeProvider();

      themeProvider.setTheme(ThemeMode.light);
      expect(themeProvider.themeMode, ThemeMode.light);

      themeProvider.setTheme(ThemeMode.dark);
      expect(themeProvider.themeMode, ThemeMode.dark);

      themeProvider.setTheme(ThemeMode.system);
      expect(themeProvider.themeMode, ThemeMode.system);
    });

    test("Light theme should not be null", () {
      final themeProvider = ThemeProvider();
      expect(themeProvider.lightTheme, isA<ThemeData>());
    });

    test("Dark theme should not be null", () {
      final themeProvider = ThemeProvider();
      expect(themeProvider.darkTheme, isA<ThemeData>());
    });
  });
}
