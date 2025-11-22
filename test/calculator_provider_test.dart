import 'package:flutter_test/flutter_test.dart';
import 'package:advanced_calculator/providers/calculator_provider.dart';

void main() {
  group('CalculatorProvider', () {
    late CalculatorProvider calc;

    setUp(() {
      calc = CalculatorProvider();
    });

    test('Initial values are empty', () {
      expect(calc.expression, "");
      expect(calc.result, "");
    });

    test('Add input works', () {
      calc.addInput("5");
      calc.addInput("+");
      calc.addInput("3");
      expect(calc.expression, "5+3");
    });

    test('Calculate simple expression', () {
      calc.addInput("5");
      calc.addInput("+");
      calc.addInput("3");
      calc.calculate();

      expect(calc.result, "8.0");
    });

    test('Delete last character', () {
      calc.expression = "123";
      calc.deleteOne();
      expect(calc.expression, "12");
    });

    test('Clear resets state', () {
      calc.expression = "10+2";
      calc.result = "12";

      calc.clear();

      expect(calc.expression, "");
      expect(calc.result, "");
    });

    test('Calculate handles invalid expressions', () {
      calc.expression = "5++3";
      calc.calculate();
      expect(calc.hasError, true);
      expect(calc.result, "Error");
    });
  });
}
