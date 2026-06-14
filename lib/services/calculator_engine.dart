import 'package:math_expressions/math_expressions.dart';

class CalculatorEngine {
  static String evaluate(
      String expression,
      ) {
    try {
      if (expression.trim().isEmpty) {
        return '0';
      }

      String formatted =
      expression
          .replaceAll('×', '*')
          .replaceAll('÷', '/')
          .replaceAll('−', '-');

      if (formatted.endsWith('+') ||
          formatted.endsWith('-') ||
          formatted.endsWith('*') ||
          formatted.endsWith('/')) {
        return 'Invalid';
      }

      Parser parser = Parser();

      Expression exp =
      parser.parse(
        formatted,
      );

      ContextModel cm =
      ContextModel();

      double result =
      exp.evaluate(
        EvaluationType.REAL,
        cm,
      );

      if (result.isInfinite) {
        return '∞';
      }

      if (result.isNaN) {
        return 'Error';
      }

      if (result ==
          result.toInt()) {
        return result
            .toInt()
            .toString();
      }

      return result
          .toStringAsFixed(2)
          .replaceAll(
        RegExp(r'0+$'),
        '',
      )
          .replaceAll(
        RegExp(r'\.$'),
        '',
      );
    } catch (_) {
      return 'Error';
    }
  }
}