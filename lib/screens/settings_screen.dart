import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../providers/history_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final history = context.read<HistoryProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: [
          // -------------------------------------------------------
          // THEME SELECTION
          // -------------------------------------------------------
          const Text("Theme", style: TextStyle(fontSize: 18)),
          const SizedBox(height: 4),

          DropdownButton<ThemeMode>(
            value: settings.themeMode,
            items: const [
              DropdownMenuItem(value: ThemeMode.system, child: Text("System Default")),
              DropdownMenuItem(value: ThemeMode.light, child: Text("Light")),
              DropdownMenuItem(value: ThemeMode.dark, child: Text("Dark")),
            ],
            onChanged: (value) {
              if (value != null) settings.updateTheme(value);
            },
          ),

          const Divider(height: 32),

          // -------------------------------------------------------
          // DECIMAL PRECISION
          // -------------------------------------------------------
          const Text("Decimal Precision", style: TextStyle(fontSize: 18)),

          Slider(
            value: settings.decimalPrecision.toDouble(),
            min: 2,
            max: 10,
            divisions: 8,
            label: settings.decimalPrecision.toString(),
            onChanged: (v) => settings.updatePrecision(v.toInt()),
          ),

          const Divider(height: 32),

          // -------------------------------------------------------
          // ANGLE MODE
          // -------------------------------------------------------
          const Text("Angle Mode", style: TextStyle(fontSize: 18)),
          SwitchListTile(
            title: Text(settings.isDegree ? "Degrees (°)" : "Radians (rad)"),
            value: settings.isDegree,
            onChanged: (v) => settings.updateAngle(v),
          ),

          const Divider(height: 32),

          // -------------------------------------------------------
          // HAPTIC FEEDBACK
          // -------------------------------------------------------
          SwitchListTile(
            title: const Text("Haptic Feedback"),
            subtitle: const Text("Vibration on button press"),
            value: settings.hapticEnabled,
            onChanged: (v) => settings.updateHaptic(v),
          ),

          const Divider(height: 32),

          // -------------------------------------------------------
          // SOUND EFFECT
          // -------------------------------------------------------
          SwitchListTile(
            title: const Text("Sound Effects"),
            subtitle: const Text("Play sound when pressing buttons"),
            value: settings.soundEnabled,
            onChanged: (v) => settings.updateSound(v),
          ),

          const Divider(height: 32),

          // -------------------------------------------------------
          // HISTORY SIZE LIMIT
          // -------------------------------------------------------
          const Text("History Size Limit", style: TextStyle(fontSize: 18)),

          DropdownButton<int>(
            value: settings.historySize,
            items: const [
              DropdownMenuItem(value: 25, child: Text("25 items")),
              DropdownMenuItem(value: 50, child: Text("50 items")),
              DropdownMenuItem(value: 100, child: Text("100 items")),
            ],
            onChanged: (v) {
              if (v != null) settings.updateHistorySize(v);
            },
          ),

          const Divider(height: 32),

          // -------------------------------------------------------
          // CLEAR ALL HISTORY
          // -------------------------------------------------------
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Clear All History"),
                  content: const Text("Are you sure you want to delete all history?"),
                  actions: [
                    TextButton(
                      child: const Text("Cancel"),
                      onPressed: () => Navigator.pop(context),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      child: const Text("Delete"),
                      onPressed: () {
                        history.clearHistory();
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("History cleared")),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
            child: const Text("Clear All History"),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
