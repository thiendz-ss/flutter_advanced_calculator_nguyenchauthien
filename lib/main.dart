import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'services/storage_service.dart';

import 'providers/calculator_provider.dart';
import 'providers/history_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/settings_provider.dart';

import 'screens/calculator_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Khởi tạo SharedPreferences
  await StorageService.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // SettingsProvider chỉ tạo 1 lần, dùng StorageService static
        ChangeNotifierProvider(
          create: (_) => SettingsProvider()..loadSettings(),
        ),

        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => CalculatorProvider()),
        ChangeNotifierProvider(create: (_) => HistoryProvider()),
      ],

      child: Consumer2<ThemeProvider, SettingsProvider>(
        builder: (context, theme, settings, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,

            // Theme lấy từ Settings
            themeMode: settings.themeMode,

            theme: theme.lightTheme,
            darkTheme: theme.darkTheme,

            home: const CalculatorScreen(),
          );
        },
      ),
    );
  }
}
