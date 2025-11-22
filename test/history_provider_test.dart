import 'package:flutter_test/flutter_test.dart';
import 'package:advanced_calculator/providers/history_provider.dart';
import 'package:advanced_calculator/models/calculation_history.dart';

void main() {
  group('HistoryProvider Tests', () {
    late HistoryProvider historyProvider;

    setUp(() {
      historyProvider = HistoryProvider();
    });

    test('Add history item', () {
      final item = CalculationHistory(
        expression: "5+3",
        result: "8",
        timestamp: DateTime.now(),  // ⬅ dùng DateTime, không dùng int
      );

      historyProvider.addHistory(item);

      expect(historyProvider.history.length, 1);
      expect(historyProvider.history[0].expression, "5+3");
    });

    test('Clear history', () {
      final item = CalculationHistory(
        expression: "1+1",
        result: "2",
        timestamp: DateTime.now(),
      );

      historyProvider.addHistory(item);
      expect(historyProvider.history.length, 1);

      historyProvider.clearHistory();
      expect(historyProvider.history.isEmpty, true);
    });
  });
}
