import 'dart:io';

class Calculator {
  String _currentExpression = '';
  double _lastResult = 0;
  bool _newExpression = true;

  void run() {
    print('\n╔════════════════════════════════╗');
    print('║      CMD CALCULATOR v1.0      ║');
    print('╚════════════════════════════════╝\n');
    print('Simple Calculator - Enter expressions directly');
    print('');
    print('COMMANDS:');
    print('  Enter expression (e.g., 25 + 60) and press Enter');
    print('  ans        - Use last result in new expression');
    print('  c/clear    - Clear everything');
    print('  help       - Show this help');
    print('  quit/exit  - Exit calculator');
    print('');

    while (true) {
      if (_lastResult != 0 && _newExpression) {
        stdout.write('[Ans: $_lastResult] ');
      }
      stdout.write('Enter expression: ');

      String? input = stdin.readLineSync()?.trim();

      if (input == null) continue;

      switch (input.toLowerCase()) {
        case 'quit':
        case 'exit':
        case 'q':
          print('\nGoodbye! 👋\n');
          return;
        case 'help':
          _showHelp();
          break;
        case 'clear':
        case 'c':
          _clear();
          break;
        case '':
          // Empty input, ignore
          break;
        default:
          _processInput(input);
      }
    }
  }

  void _showHelp() {
    print('\n═══ HELP ═══');
    print('Enter expressions directly and press Enter to calculate.\n');
    print('EXAMPLES:');
    print('  Enter expression: 25 + 60');
    print('  = 85');
    print('  Enter expression: 100 / 4');
    print('  = 25');
    print('  Enter expression: 5 * 6 + 3');
    print('  = 33\n');
    print('Use "ans" to reference the last result:');
    print('  Enter expression: ans + 15');
    print('  = 48\n');
    print('Type "quit" to exit.\n');
  }

  void _clear() {
    _currentExpression = '';
    _lastResult = 0;
    _newExpression = true;
    print('Cleared!\n');
  }

  void _processInput(String input) {
    try {
      // Replace 'ans' with last result
      String processedInput = input.replaceAll('ans', _lastResult.toString());

      // Replace multiplication and division symbols
      processedInput = processedInput
          .replaceAll('×', '*')
          .replaceAll('÷', '/')
          .replaceAll('x', '*')
          .replaceAll('X', '*');

      // Calculate the result
      double result = evaluateExpression(processedInput);

      // Format result
      String formattedResult;
      if (result == result.roundToDouble()) {
        formattedResult = result.toInt().toString();
      } else {
        formattedResult = result.toStringAsFixed(8);
        // Remove trailing zeros
        formattedResult = formattedResult.replaceAll(RegExp(r'0*$'), '');
        if (formattedResult.endsWith('.')) {
          formattedResult =
              formattedResult.substring(0, formattedResult.length - 1);
        }
      }

      print('= $formattedResult\n');
      _lastResult = result;
      _newExpression = true;
    } catch (e) {
      print('Error: Invalid expression');
      print('Please use format like: 25 + 60 or 100 / 4\n');
    }
  }

  double evaluateExpression(String expr) {
    // Remove all spaces
    String expression = expr.replaceAll(RegExp(r'\s+'), '');

    if (expression.isEmpty) {
      throw Exception('Empty expression');
    }

    // Validate characters
    if (!RegExp(r'^[\d+\-*/.]+$').hasMatch(expression)) {
      throw Exception('Invalid characters in expression');
    }

    // Handle case where expression starts with operator
    if ('+-*/'.contains(expression[0])) {
      expression = '0$expression';
    }

    // Tokenize and evaluate
    List<dynamic> tokens = tokenize(expression);
    return parseTokens(tokens);
  }

  List<dynamic> tokenize(String expr) {
    List<dynamic> tokens = [];
    String currentNum = '';

    for (int i = 0; i < expr.length; i++) {
      String char = expr[i];

      if ('0123456789.'.contains(char)) {
        currentNum += char;
      } else if ('+-*/'.contains(char)) {
        if (currentNum.isNotEmpty) {
          tokens.add(double.parse(currentNum));
          currentNum = '';
        }
        // Handle negative numbers at start
        if (char == '-' &&
            (i == 0 || (i > 0 && '+-*/'.contains(expr[i - 1])))) {
          currentNum = '-';
        } else {
          tokens.add(char);
        }
      }
    }

    if (currentNum.isNotEmpty && currentNum != '-') {
      tokens.add(double.parse(currentNum));
    }

    if (tokens.isEmpty) {
      throw Exception('No valid numbers found');
    }

    return tokens;
  }

  double parseTokens(List<dynamic> tokens) {
    if (tokens.length == 1) {
      return tokens[0] is double ? tokens[0] : 0;
    }

    // Handle multiplication and division first (order of operations)
    List<dynamic> newTokens = [];
    int i = 0;

    while (i < tokens.length) {
      if (i < tokens.length - 1 &&
          (tokens[i + 1] == '*' || tokens[i + 1] == '/')) {
        double left = tokens[i] is double ? tokens[i] : 0;
        String op = tokens[i + 1];
        double right = (i + 2 < tokens.length && tokens[i + 2] is double)
            ? tokens[i + 2]
            : 0;
        double result = op == '*' ? left * right : left / right;
        tokens[i] = result;
        tokens.removeAt(i + 1); // Remove operator
        tokens.removeAt(i + 1); // Remove right number
      } else {
        i++;
      }
    }

    // Handle addition and subtraction
    double result = tokens[0] is double ? tokens[0] : 0;
    for (int j = 1; j < tokens.length; j += 2) {
      if (j + 1 >= tokens.length) break;

      String op = tokens[j];
      double num = tokens[j + 1] is double ? tokens[j + 1] : 0;

      switch (op) {
        case '+':
          result += num;
          break;
        case '-':
          result -= num;
          break;
      }
    }

    return result;
  }
}

void main() {
  Calculator calculator = Calculator();
  calculator.run();
}
