// lib/utils/expression_parser.dart
import 'dart:math' as math;
import 'package:math_expressions/math_expressions.dart';

class ExpressionParser {
  final bool degrees;
  ExpressionParser({this.degrees = true});

  String _normalize(String s) {
    var str = s.replaceAll('×','*').replaceAll('÷','/').replaceAll('π', math.pi.toString()).replaceAll('e', math.e.toString());
    // factorial transform handled externally
    return str;
  }

  double evaluate(String exprRaw) {
    final expr = _normalize(exprRaw);
    final p = Parser();
    final parsed = p.parse(expr);
    final cm = ContextModel();
    final val = parsed.evaluate(EvaluationType.REAL, cm);
    return (val as num).toDouble();
  }
}
