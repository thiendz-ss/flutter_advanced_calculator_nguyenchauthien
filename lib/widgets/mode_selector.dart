// lib/widgets/mode_selector.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class ModeSelector extends StatelessWidget {
  const ModeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final calc = context.watch<CalculatorProvider>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _chip(context, "Basic", CalcMode.basic, calc.currentMode == CalcMode.basic),
        const SizedBox(width: 8),
        _chip(context, "Scientific", CalcMode.scientific, calc.currentMode == CalcMode.scientific),
        const SizedBox(width: 8),
        _chip(context, "Programmer", CalcMode.programmer, calc.currentMode == CalcMode.programmer),
      ],
    );
  }

  Widget _chip(BuildContext context, String label, CalcMode mode, bool active) {
    return GestureDetector(
      onTap: () => context.read<CalculatorProvider>().setMode(mode),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: active ? const Color(0xFFEF8354) : const Color(0xFF4F5D75),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(color: active ? Colors.white : Colors.white70, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
