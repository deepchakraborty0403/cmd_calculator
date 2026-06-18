import 'dart:io';

import 'calculator_logic.dart';

class CmdInterface {
  final CalculatorLogic calculator = CalculatorLogic();
  bool running = true;

  void run() {
    print('\n╔════════════════════════════════╗');
    print('║      CMD CALCULATOR v1.0      ║');
    print('╚════════════════════════════════╝');
    print('Commands:');
    print('  - Enter numbers and operators (+, -, *, /)');
    print('  - Type "c" to clear');
    print('  - Type "b" to backspace');
    print('  - Type "=" or press Enter to calculate');
    print('  - Type "q" to quit\n');

    while (running) {
      stdout.write('Expression: ${calculator.display}');
      if (calculator.result != '0' && calculator.result != calculator.display) {
        stdout.write(' = ${calculator.result}');
      }
      stdout.write('\nInput: ');

      String? input = stdin.readLineSync()?.trim();

      if (input == null || input.isEmpty) continue;

      switch (input.toLowerCase()) {
        case 'q':
        case 'quit':
        case 'exit':
          running = false;
          print('\nThank you for using CMD Calculator! Goodbye!\n');
          break;
        case 'c':
        case 'clear':
          calculator.clear();
          break;
        case 'b':
        case 'back':
        case 'del':
        case 'delete':
          calculator.backspace();
          break;
        case '=':
          calculator.calculate();
          break;
        default:
          // Handle operations
          if (RegExp(r'^[\d+\-*/().%\s]+$').hasMatch(input)) {
            for (var char in input.split('')) {
              if (char != ' ') {
                calculator.input(char);
              }
            }
          } else {
            print(
              'Invalid input. Please use numbers and operators (+, -, *, /)',
            );
          }
      }

      print('─' * 35);
    }
  }
}
