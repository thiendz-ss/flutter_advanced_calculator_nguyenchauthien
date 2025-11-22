import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:math_expressions/math_expressions.dart';

enum CalcMode { basic, scientific, programmer }
enum AngleMode { degrees, radians }

class CalculatorProvider extends ChangeNotifier {
  // ======================================
  // STATE
  // ======================================
  String expression = "";
  String result = "";
  bool hasError = false;

  CalcMode currentMode = CalcMode.basic;
  AngleMode angleMode = AngleMode.degrees;

  double fontScale = 1.0;

  double memory = 0;
  bool hasMemory = false;

  List<String> history = [];

  // ======================================
  // CONSTRUCTOR
  // ======================================
  CalculatorProvider() {
    _loadPreferences();
  }

  // ======================================
  // DISPLAY GETTERS (BỔ SUNG CHO UI)
  // ======================================

  /// HIỂN THỊ CHÍNH (UI sẽ cần cái này)
  String get display {
    if (hasError) return "Error";

    if (result.isNotEmpty) {
      return result;
    }

    if (expression.isEmpty) return "0";

    return expression;
  }

  /// Dòng nhỏ phía trên (optional)
  String get expressionForUI {
    return expression;
  }

  // ======================================
  // FONT SIZE
  // ======================================
  void updateFontScale(double scale) {
    fontScale = scale.clamp(0.6, 2.5);
    notifyListeners();
  }

  // ======================================
  // MODE SWITCH
  // ======================================
  void setMode(CalcMode mode) async {
    currentMode = mode;
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("mode", mode.name);
    notifyListeners();
  }

  // ======================================
  // ANGLE MODE DEG/RAD
  // ======================================
  void setAngleMode(AngleMode mode) async {
    angleMode = mode;
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("angle", mode.name);
    notifyListeners();
  }

  bool get isDeg => angleMode == AngleMode.degrees;

  // ======================================
  // INPUT HANDLING
  // ======================================
  void addInput(String value) {
    hasError = false;

    if (value == "=") {
      calculate();
      return;
    }

    if (_needsImplicitMultiply(value)) {
      expression += "*";
    }

    expression += value;
    notifyListeners();
  }

  bool _needsImplicitMultiply(String next) {
    if (expression.isEmpty) return false;

    final last = expression.substring(expression.length - 1);

    final isNumberOrParen = RegExp(r"[0-9)]").hasMatch(last);
    final isFuncOrConst = RegExp(r"[a-zπe(]").hasMatch(next);

    return isNumberOrParen && isFuncOrConst;
  }

  // ======================================
  // DELETE + CLEAR
  // ======================================
  void deleteOne() {
    if (expression.isNotEmpty) {
      expression = expression.substring(0, expression.length - 1);
      notifyListeners();
    }
  }

  void clear() {
    expression = "";
    result = "";
    hasError = false;
    notifyListeners();
  }

  // ======================================
  // SCIENTIFIC FUNCTIONS
  // ======================================
  void addScientificFunction(String fn) {
    switch (fn) {
      case "sin":
      case "cos":
      case "tan":
      case "asin":
      case "acos":
      case "atan":
      case "ln":
        expression += "$fn(";
        break;

      case "log":
        expression += "log(";
        break;

      case "log₂":
        expression += "log2(";
        break;

      case "x²":
        expression += "^2";
        break;

      case "x³":
        expression += "^3";
        break;

      case "√":
        expression += "sqrt(";
        break;

      case "∛":
        expression += "cbrt(";
        break;

      case "xʸ":
        expression += "^";
        break;

      case "π":
        expression += "π";
        break;

      case "e":
        expression += "e";
        break;

      case "n!":
        expression += "!";
        break;
    }

    notifyListeners();
  }

  // ======================================
  // FACTORIAL HANDLER
  // ======================================
  int _factorial(int n) {
    if (n < 0) throw Exception("Negative factorial");
    if (n == 0) return 1;
    int r = 1;
    for (int i = 1; i <= n; i++) r *= i;
    return r;
  }

  String _handleFactorial(String exp) {
    while (exp.contains("!")) {
      final idx = exp.indexOf("!");
      int start = idx - 1;

      while (start >= 0 && RegExp(r"[0-9]").hasMatch(exp[start])) {
        start--;
      }

      String numStr = exp.substring(start + 1, idx);
      int num = int.parse(numStr);

      int fact = _factorial(num);

      exp = exp.replaceFirst("$numStr!", fact.toString());
    }

    return exp;
  }

  // ======================================
  // CALCULATE
  // ======================================
  void calculate() {
    try {
      String exp = expression;

      exp = exp
          .replaceAll("×", "*")
          .replaceAll("÷", "/")
          .replaceAll("π", "3.14159265358979")
          .replaceAll("e", "2.718281828459")
          .replaceAll("log2(", "log( , 2)");

      exp = _handleFactorial(exp);

      Parser parser = Parser();
      Expression parsed = parser.parse(exp);
      ContextModel cm = ContextModel();

      double eval = parsed.evaluate(EvaluationType.REAL, cm);

      result = eval.toString();
      hasError = false;

      _pushHistory("$expression = $result");
      _saveHistory();

    } catch (e) {
      result = "Error";
      hasError = true;
    }

    notifyListeners();
  }

  // ======================================
  // MEMORY FUNCTIONS
  // ======================================
  void memoryAdd() async {
    if (result.isNotEmpty && result != "Error") {
      memory += double.parse(result);
      hasMemory = true;

      final prefs = await SharedPreferences.getInstance();
      prefs.setDouble("memory", memory);
      prefs.setBool("hasMemory", hasMemory);

      notifyListeners();
    }
  }

  void memorySubtract() async {
    if (result.isNotEmpty && result != "Error") {
      memory -= double.parse(result);
      hasMemory = true;

      final prefs = await SharedPreferences.getInstance();
      prefs.setDouble("memory", memory);
      prefs.setBool("hasMemory", hasMemory);

      notifyListeners();
    }
  }

  void memoryClear() async {
    memory = 0;
    hasMemory = false;

    final prefs = await SharedPreferences.getInstance();
    prefs.setDouble("memory", 0);
    prefs.setBool("hasMemory", false);

    notifyListeners();
  }

  void memoryRecall() {
    expression += memory.toString();
    result = memory.toString();
    notifyListeners();
  }

  // ======================================
  // HISTORY
  // ======================================
  void _pushHistory(String item) {
    if (history.length >= 50) {
      history.removeAt(0);
    }
    history.add(item);
  }

  void clearHistory() async {
    history.clear();
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList("history", []);
    notifyListeners();
  }

  Future<void> _saveHistory() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList("history", history);
  }

  // ======================================
  // LOAD PREFS
  // ======================================
  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();

    final modeStr = prefs.getString("mode");
    if (modeStr != null) {
      currentMode = CalcMode.values.firstWhere((m) => m.name == modeStr);
    }

    final angleStr = prefs.getString("angle");
    if (angleStr != null) {
      angleMode = AngleMode.values.firstWhere((a) => a.name == angleStr);
    }

    memory = prefs.getDouble("memory") ?? 0;
    hasMemory = prefs.getBool("hasMemory") ?? false;

    history = prefs.getStringList("history") ?? [];

    notifyListeners();
  }
}
