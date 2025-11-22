import 'package:flutter_test/flutter_test.dart';
import 'package:advanced_calculator/providers/calculator_provider.dart';

void main() {
  final calc = CalculatorProvider();

  group("Scientific Calculations", () {
    test("sin(30) → 0.5", () {
      calc.expression = "sin(30)";
      calc.calculate();
      expect(double.parse(calc.result).toStringAsFixed(1), "0.5");
    });

    test("cos(60) → 0.5", () {
      calc.expression = "cos(60)";
      calc.calculate();
      expect(double.parse(calc.result).toStringAsFixed(1), "0.5");
    });

    test("tan(45) → 1", () {
      calc.expression = "tan(45)";
      calc.calculate();
      expect(double.parse(calc.result).round(), 1);
    });

    test("log(100) → 2", () {
      calc.expression = "log(100)";
      calc.calculate();
      expect(double.parse(calc.result).round(), 2);
    });

    test("ln(e) → 1", () {
      calc.expression = "ln(e)";
      calc.calculate();
      expect(double.parse(calc.result).round(), 1);
    });

    test("√16 → 4", () {
      calc.expression = "sqrt(16)";
      calc.calculate();
      expect(double.parse(calc.result), 4);
    });

    test("2^3 → 8", () {
      calc.expression = "2^3";
      calc.calculate();
      expect(double.parse(calc.result), 8);
    });
  });
}
