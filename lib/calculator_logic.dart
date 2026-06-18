import 'package:math_expressions/math_expressions.dart';

class CalculatorLogic {
  String _expression = '';
  String _result = '0';
  String _display = '0';
  bool _shouldClearDisplay = false;

  String get display => _display;
  String get result => _result;

  void input(String value) {
    if (value == 'C') {
      clear();
      return;
    }

    if (value == 'DEL') {
      backspace();
      return;
    }

    if (value == '=') {
      calculate();
      return;
    }

    if (value == '%') {
      percentage();
      return;
    }

    if (value == '+/-') {
      toggleSign();
      return;
    }

    if (_shouldClearDisplay) {
      if (isOperator(value)) {
        _expression = _result;
        _display = _result;
      } else {
        _expression = '';
        _display = '';
      }
      _shouldClearDisplay = false;
    }

    // Prevent multiple operators
    if (isOperator(value) && _expression.isNotEmpty) {
      String lastChar = _expression[_expression.length - 1];
      if (isOperator(lastChar)) {
        _expression = _expression.substring(0, _expression.length - 1);
        _display = _display.substring(0, _display.length - 1);
      }
    }

    // Prevent multiple dots
    if (value == '.' && _expression.isNotEmpty) {
      int lastOperator = -1;
      for (int i = _expression.length - 1; i >= 0; i--) {
        if (isOperator(_expression[i])) {
          lastOperator = i;
          break;
        }
      }
      String currentNumber = lastOperator >= 0
          ? _expression.substring(lastOperator + 1)
          : _expression;
      if (currentNumber.contains('.')) {
        return;
      }
    }

    _expression += value;
    _display += value;
  }

  void clear() {
    _expression = '';
    _result = '0';
    _display = '0';
    _shouldClearDisplay = false;
  }

  void backspace() {
    if (_expression.isNotEmpty) {
      _expression = _expression.substring(0, _expression.length - 1);
      _display = _display.substring(0, _display.length - 1);
      if (_expression.isEmpty) {
        _display = '0';
      }
    }
  }

  void calculate() {
    try {
      // Already using * and / so no conversion needed
      String mathExpression = _expression;

      Parser p = Parser();
      Expression exp = p.parse(mathExpression);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);

      if (eval == eval.roundToDouble()) {
        _result = eval.toInt().toString();
      } else {
        _result = eval.toStringAsFixed(8);
        _result = _result.replaceAll(RegExp(r'0*$'), '');
        if (_result.endsWith('.')) {
          _result = _result.substring(0, _result.length - 1);
        }
      }

      _display = _result;
      _expression = _result;
      _shouldClearDisplay = true;
    } catch (e) {
      _display = 'Error';
      _result = 'Error';
      _shouldClearDisplay = true;
    }
  }

  void percentage() {
    try {
      String mathExpression = _expression;

      Parser p = Parser();
      Expression exp = p.parse('($mathExpression)/100');
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      _result = eval.toString();
      _display = _result;
      _expression = _result;
      _shouldClearDisplay = true;
    } catch (e) {
      _display = 'Error';
      _result = 'Error';
    }
  }

  void toggleSign() {
    if (_display.startsWith('-')) {
      _display = _display.substring(1);
      _expression = _expression.substring(1);
    } else if (_display != '0' && _display != 'Error') {
      _display = '-$_display';
      _expression = '-$_expression';
    }
  }

  bool isOperator(String value) {
    return ['+', '-', '*', '/'].contains(value);
  }
}
