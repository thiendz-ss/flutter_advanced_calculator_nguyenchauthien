// lib/screens/calculator_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import '../widgets/button_grid.dart';
import '../widgets/display_area.dart';
import '../widgets/mode_selector.dart';
import 'history_screen.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final calc = context.watch<CalculatorProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFF2D3142),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Top mode selector (Basic / Scientific / Programmer)
              const ModeSelector(),
              const SizedBox(height: 12),

              // Display area (NO SCALE gesture → tránh crash Flutter Web)
              GestureDetector(
                onHorizontalDragEnd: (details) {
                  // Swipe right → delete one
                  if (details.primaryVelocity != null &&
                      details.primaryVelocity! > 0) {
                    context.read<CalculatorProvider>().deleteOne();
                  }
                },

                onVerticalDragEnd: (details) {
                  // Swipe up → open History
                  if (details.primaryVelocity != null &&
                      details.primaryVelocity! < 0) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const HistoryScreen(),
                      ),
                    );
                  }
                },

                child: DisplayArea(
                  expression: calc.expressionForUI,
                  result: calc.display,
                  fontScale: calc.fontScale,
                ),
              ),

              const SizedBox(height: 12),

              // Buttons grid area
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: const ButtonGrid(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
