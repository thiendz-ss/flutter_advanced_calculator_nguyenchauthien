// lib/widgets/button_grid.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import 'calculator_button.dart';

class ButtonGrid extends StatelessWidget {
  const ButtonGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final calc = context.watch<CalculatorProvider>();
    if (calc.currentMode == CalcMode.basic) return _basic(context);
    if (calc.currentMode == CalcMode.scientific) return _scientific(context);
    return _programmer(context);
  }

  Widget _grid(BuildContext context, List<String> labels, int columns) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemCount: labels.length,
      itemBuilder: (c, i) {
        final label = labels[i];
        return CalculatorButton(
          label: label,
          onTap: () => _onTap(context, label),
          onLongPress: label == "C" ? () => context.read<CalculatorProvider>().clearHistory() : null,
        );
      },
    );
  }

  void _onTap(BuildContext context, String label) {
    final calc = context.read<CalculatorProvider>();
    // handle scientific shortcuts
    final sciLabels = {
      "sin","cos","tan","asin","acos","atan","ln","log","√","x²","xʸ","π","e","n!","∛"
    };
    if (sciLabels.contains(label)) {
      calc.addScientificFunction(label);
      return;
    }

    // memory
    if (label == "M+") { calc.memoryAdd(); return; }
    if (label == "M-") { calc.memorySubtract(); return; }
    if (label == "MR") { calc.memoryRecall(); return; }
    if (label == "MC") { calc.memoryClear(); return; }

    // mode toggles in programmer: handle in provider or UI (simple pass)
    calc.addInput(label);
  }

  Widget _basic(BuildContext context) {
    final labels = [
      "C","CE","%","÷",
      "7","8","9","×",
      "4","5","6","-",
      "1","2","3","+",
      "+/-","0",".","="
    ];
    return _grid(context, labels, 4);
  }

  Widget _scientific(BuildContext context) {
    final labels = [
      "2nd","sin","cos","tan","ln","log",
      "x²","√","xʸ","(",")","÷",
      "MC","7","8","9","C","×",
      "MR","4","5","6","CE","-",
      "M+","1","2","3","%","+",
      "M-","±","0",".","π","="
    ];
    return _grid(context, labels, 6);
  }

  Widget _programmer(BuildContext context) {
    final labels = [
      "HEX","DEC","BIN","OCT",
      "<<",">>", "&","|",
      "^","~","(",")",
      "7","8","9","C",
      "4","5","6","CE",
      "1","2","3","=",
      "0","A","B","C",
      "D","E","F",
    ];
    return _grid(context, labels, 4);
  }
}
