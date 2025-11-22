// lib/screens/history_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final calc = context.watch<CalculatorProvider>();
    final hist = calc.history.reversed.toList();
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: ListView.separated(
        itemCount: hist.length,
        separatorBuilder: (_,__) => const Divider(),
        itemBuilder: (c,i) {
          final item = hist[i];
          return ListTile(
            title: Text(item, style: const TextStyle(fontSize: 16)),
            onTap: () {
              // reuse item (format: "expr = result")
              final parts = item.split(" = ");
              if (parts.isNotEmpty) {
                context.read<CalculatorProvider>().expression = parts[0];
                Navigator.pop(context);
              }
            },
          );
        },
      ),
    );
  }
}
