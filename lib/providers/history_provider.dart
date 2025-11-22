import 'package:flutter/material.dart';
import '../models/calculation_history.dart';
import '../services/storage_service.dart';

class HistoryProvider extends ChangeNotifier {
  List<CalculationHistory> history = [];

  // Load from storage
  void loadHistory() {
    history = StorageService.getHistoryList();
    notifyListeners();
  }

  // Add a new history item
  void addHistory(CalculationHistory item) {
    history.add(item);

    // Save to local storage
    StorageService.saveHistoryList(history);

    notifyListeners();
  }

  // Clear all history
  void clearHistory() {
    history.clear();
    StorageService.saveHistoryList(history);
    notifyListeners();
  }
}
